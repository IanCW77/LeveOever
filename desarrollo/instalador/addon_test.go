//go:build !windows

package main

import (
	"archive/zip"
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"testing"
)

func hazZip(v string, extra ...string) []byte {
	var b bytes.Buffer
	z := zip.NewWriter(&b)
	for _, c := range carpetas {
		w, _ := z.Create(c + "/" + c + ".toc")
		fmt.Fprintf(w, "## Interface: 16001\n## Version: %s\n", v)
	}
	for _, e := range extra {
		w, _ := z.Create(e)
		w.Write([]byte("x"))
	}
	z.Close()
	return b.Bytes()
}
func juego(t *testing.T) string {
	d := filepath.Join(t.TempDir(), "World of Warcraft")
	os.MkdirAll(filepath.Join(d, "_forever_"), 0o755)
	return addonsEn(d)
}
func limpio(t *testing.T, addons string) {
	t.Helper()
	if r, _ := filepath.Glob(filepath.Join(filepath.Dir(addons), "LeveOever-obra-*")); len(r) > 0 {
		t.Fatal("quedaron restos", r)
	}
}
func bien(t *testing.T, err error) {
	t.Helper()
	if err != nil {
		t.Fatal(err)
	}
}

func TestVersiones(t *testing.T) {
	for _, c := range []struct {
		a, b string
		r    bool
	}{{"1.10.0", "1.9.9", true}, {"1.2.0", "1.2.0", false}, {"1.2", "1.2.0", false}, {"1.2.0", "", true}, {"", "1.0", false}, {"1.2.0", "1.2.1", false}} {
		if masNueva(c.a, c.b) != c.r {
			t.Error(c)
		}
	}
}
func TestCarpeta(t *testing.T) {
	a := juego(t)
	f := filepath.Dir(filepath.Dir(a))
	for _, p := range []string{filepath.Dir(f), f, filepath.Join(f, "Interface"), a, ` "` + f + `" `} {
		if addonsEn(p) != a {
			t.Error(p, addonsEn(p))
		}
	}
	if addonsEn(t.TempDir()) != "" || addonsEn("") != "" {
		t.Error("acepta una carpeta sin el juego")
	}
}
func TestInstalaYActualiza(t *testing.T) {
	a := juego(t)
	otro := filepath.Join(a, "OtroAddon", "x.lua")
	os.MkdirAll(filepath.Dir(otro), 0o755)
	os.WriteFile(otro, []byte("y"), 0o644)
	_, err := instala(hazZip("1.0.0", "LeveOever/viejo.lua"), a)
	bien(t, err)
	v, err := instala(hazZip("1.1.0"), a)
	bien(t, err)
	if v != "1.1.0" || instalada(a) != "1.1.0" || existe(filepath.Join(a, "LeveOever", "viejo.lua")) || !existe(otro) {
		t.Fatal("mal actualizado")
	}
	limpio(t, a)
}
func TestDeshace(t *testing.T) {
	defer func() { mueve = os.Rename }()
	for corte := 1; corte <= 8; corte++ {
		mueve = os.Rename
		a := juego(t)
		_, err := instala(hazZip("1.0.0", "LeveOever/viejo.lua"), a)
		bien(t, err)
		n := 0
		mueve = func(x, y string) error {
			if n++; n == corte {
				return errors.New("archivo en uso")
			}
			return os.Rename(x, y)
		}
		if _, err := instala(hazZip("2.0.0"), a); err == nil {
			t.Fatal("no avisó", corte)
		}
		for _, c := range carpetas {
			b, _ := os.ReadFile(filepath.Join(a, c, c+".toc"))
			if versionDe(b) != "1.0.0" {
				t.Fatal("no se deshizo", corte, c)
			}
		}
		limpio(t, a)
	}
}
func TestRechaza(t *testing.T) {
	a := juego(t)
	for _, e := range []string{"../fuera.lua", "LeveOever/../../fuera.lua", "OtroAddon/x.lua", `LeveOever/..\x.lua`, "/LeveOever/x", "LeveOever/C:x"} {
		if _, err := instala(hazZip("9.0", e), a); err == nil {
			t.Error("aceptó", e)
		}
	}
	if _, err := instala([]byte("no es un zip"), a); err == nil || existe(a) {
		t.Error("tocó algo con un archivo malo")
	}
	// Un enlace (por ejemplo, a la carpeta de desarrollo) no se toca.
	os.MkdirAll(a, 0o755)
	if os.Symlink(t.TempDir(), filepath.Join(a, "LeveOever")) == nil {
		if _, err := instala(hazZip("9.0"), a); err == nil {
			t.Error("pisó un enlace")
		}
	}
}
func TestEnLinea(t *testing.T) {
	bueno := hazZip("1.3.0")
	s := sha256.Sum256(bueno)
	suma, tag, cuerpo := "sha256:"+hex.EncodeToString(s[:]), "v1.3.0", bueno
	var srv *httptest.Server
	descargas := 0
	srv = httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/repos/uno/dos/releases/latest" {
			fmt.Fprintf(w, `{"tag_name":%q,"assets":[{"name":"otro.exe","browser_download_url":"x"},{"name":"LeveOever-%s.zip","browser_download_url":"%s/z","digest":%q}]}`, tag, tag[1:], srv.URL, suma)
			return
		}
		descargas++
		w.Write(cuerpo)
	}))
	defer srv.Close()
	viejo := cliente
	cliente, api, origen = srv.Client(), srv.URL, "uno/dos"
	defer func() { cliente, origen, abierto = viejo, "", false }()
	a := juego(t)
	_, err := instala(hazZip("1.2.0"), a)
	bien(t, err)

	t.Setenv("LEVEO_CASA", t.TempDir())
	os.WriteFile(archivoCarpeta(), []byte(a), 0o644)
	abierto = true
	enSilencio()
	if instalada(a) != "1.2.0" {
		t.Fatal("actualizó con el juego abierto")
	}
	abierto = false
	cuerpo = append([]byte{}, bueno...)
	cuerpo[len(cuerpo)/2] ^= 1
	if _, err := actualiza(a); err == nil || instalada(a) != "1.2.0" {
		t.Fatal("aceptó una descarga alterada")
	}
	cuerpo = bueno
	guarda := suma
	suma = ""
	if _, err := actualiza(a); err == nil {
		t.Fatal("aceptó sin suma")
	}
	suma, tag = guarda, "v1.4.0"
	if _, err := actualiza(a); err == nil {
		t.Fatal("aceptó una versión que no coincide")
	}
	tag = "v1.3.0"
	enSilencio()
	if instalada(a) != "1.3.0" {
		t.Fatal("no actualizó")
	}
	n := descargas
	enSilencio()
	if descargas != n {
		t.Fatal("descarga lo que ya tiene")
	}
	// Quitado a mano: no vuelve.
	os.RemoveAll(filepath.Join(a, "LeveOever"))
	enSilencio()
	if instalada(a) != "" {
		t.Fatal("lo reinstaló")
	}
}
func TestJuegoAbierto(t *testing.T) {
	if !hayJuego("\"explorer.exe\",\"1\"\r\n\"Wow.exe\",\"22\",\"Console\"\r\n") || !hayJuego("\"WowClassic.exe\",\"22\"") || hayJuego("\"wowhead\",\"1\"\r\n\"Battle.net.exe\",\"3\"") {
		t.Error("detección del juego")
	}
}
func TestCargaReal(t *testing.T) {
	a := juego(t)
	v, err := instala(addonZip, a)
	bien(t, err)
	if v != instalada(a) || !existe(filepath.Join(a, "LeveOever", "Nucleo", "Zona.lua")) {
		t.Fatal("carga incompleta")
	}
	t.Log("versión dentro del instalador:", v)
}

// Lo que hace el botón Instalar: siempre acaba la versión más nueva, con o sin conexión.
func TestTrabaja(t *testing.T) {
	t.Setenv("LEVEO_CASA", filepath.Join(t.TempDir(), "casa"))
	viejoZip, viejoOrigen, viejaAPI, viejoCliente := addonZip, origen, api, cliente
	defer func() {
		addonZip, origen, api, cliente, falla = viejoZip, viejoOrigen, viejaAPI, viejoCliente, errors.New("solo en Windows")
	}()
	falla = nil
	nuevo := hazZip("2.0.0")
	suma := sha256.Sum256(nuevo)
	var s *httptest.Server
	s = httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path == "/z" {
			w.Write(nuevo)
			return
		}
		fmt.Fprintf(w, `{"tag_name":"v2.0.0","assets":[{"name":"LeveOever-2.0.0.zip","browser_download_url":"%s/z","digest":"sha256:%s"}]}`, s.URL, hex.EncodeToString(suma[:]))
	}))
	origen, api, cliente = "a/b", s.URL, s.Client()
	nada := func(string) {}
	for _, c := range []struct{ trae, antes, queda string }{{"1.0.0", "", "2.0.0"}, {"1.0.0", "1.0.0", "2.0.0"}, {"2.0.0", "1.0.0", "2.0.0"}, {"2.0.0", "2.0.0", "2.0.0"}, {"3.0.0", "1.0.0", "3.0.0"}, {"1.0.0", "4.0.0", "4.0.0"}} {
		a := juego(t)
		if c.antes != "" {
			_, err := instala(hazZip(c.antes), a)
			bien(t, err)
		}
		addonZip = hazZip(c.trae)
		r, err := trabaja(a, true, false, nada)
		bien(t, err)
		if r.antes != c.antes || r.ahora != c.queda || instalada(a) != c.queda || len(r.avisos) > 0 {
			t.Fatal(c, r)
		}
		if programada == "" || !existe(programada) || guardada() != a {
			t.Fatal("no quedó programado")
		}
		limpio(t, a)
	}
	s.Close() // sin conexión
	a := juego(t)
	os.MkdirAll(filepath.Join(a, "LeveoForever"), 0o755)
	os.MkdirAll(filepath.Join(a, "Otro"), 0o755)
	addonZip = hazZip("1.0.0")
	r, err := trabaja(a, false, false, nada)
	bien(t, err)
	if r.ahora != "1.0.0" || len(r.avisos) != 1 || programada != "" || existe(filepath.Join(casa(), "LeveOever-Actualizador.exe")) || len(viejas(a)) != 1 {
		t.Fatal("sin conexión", r)
	}
	_, err = trabaja(a, false, true, nada)
	bien(t, err)
	if len(viejas(a)) != 0 || !existe(filepath.Join(a, "Otro")) {
		t.Fatal("carpetas antiguas")
	}
}
func TestTerminos(t *testing.T) {
	t.Setenv("LEVEO_CASA", filepath.Join(t.TempDir(), "casa"))
	if aceptados() {
		t.Fatal("aceptados sin aceptar")
	}
	bien(t, acepta())
	if !aceptados() {
		t.Fatal("no lo recuerda")
	}
	viejo := terminos
	defer func() { terminos = viejo }()
	terminos += "x"
	if aceptados() {
		t.Fatal("otro texto pide aceptar otra vez")
	}
}
