// Instala y actualiza las carpetas de LeveOever dentro de Interface\AddOns. Licencia GPL-3.0.
package main

import (
	"archive/zip"
	"bytes"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"time"
)

// Las únicas carpetas que este programa crea, cambia o borra.
var carpetas = []string{"LeveOever", "LeveOever_Caminos", "LeveOever_CaminosEste", "LeveOever_CaminosKalimdor"}

// Las del nombre antiguo del addon.
var antiguas = []string{"LeveoForever", "LeveoForever_Caminos", "LeveoForever_CaminosEste", "LeveoForever_CaminosKalimdor"}

const topeZip = 200 << 20   // bytes de una descarga
const topeTotal = 500 << 20 // bytes ya descomprimidos

var reVersion = regexp.MustCompile(`(?m)^## Version:[ \t]*([0-9]+(?:\.[0-9]+)*)`)

func versionDe(toc []byte) string {
	m := reVersion.FindSubmatch(toc)
	if m == nil {
		return ""
	}
	return string(m[1])
}

func instalada(addons string) string {
	b, err := os.ReadFile(filepath.Join(addons, "LeveOever", "LeveOever.toc"))
	if err != nil {
		return ""
	}
	return versionDe(b)
}

// ¿Es a más nueva que b? "" es la más vieja.
func masNueva(a, b string) bool {
	x, y := strings.Split(a, "."), strings.Split(b, ".")
	for i := 0; i < len(x) || i < len(y); i++ {
		var n, m int
		if i < len(x) {
			n, _ = strconv.Atoi(x[i])
		}
		if i < len(y) {
			m, _ = strconv.Atoi(y[i])
		}
		if n != m {
			return n > m
		}
	}
	return false
}

func existe(p string) bool { _, err := os.Lstat(p); return err == nil }
func esCarpeta(p string) bool {
	i, err := os.Stat(p)
	return err == nil && i.IsDir()
}

// La carpeta AddOns a partir de la del juego, de _forever_ o de la propia AddOns. "" si ahí no está WoW Forever.
func addonsEn(p string) string {
	p = strings.Trim(strings.TrimSpace(p), `"`)
	if p == "" {
		return ""
	}
	p = filepath.Clean(p)
	for q, i := p, 0; i < 4; q, i = filepath.Dir(q), i+1 {
		if strings.EqualFold(filepath.Base(q), "_forever_") && esCarpeta(q) {
			return filepath.Join(q, "Interface", "AddOns")
		}
	}
	if f := filepath.Join(p, "_forever_"); esCarpeta(f) {
		return filepath.Join(f, "Interface", "AddOns")
	}
	return ""
}

// Lee el .zip entero antes de tocar nada: solo admite nuestras carpetas y rutas sin trampas.
func revisa(datos []byte) (*zip.Reader, string, error) {
	z, err := zip.NewReader(bytes.NewReader(datos), int64(len(datos)))
	if err != nil {
		return nil, "", fmt.Errorf("el archivo está dañado: %w", err)
	}
	var total uint64
	version, vistas := "", map[string]bool{}
	for _, f := range z.File {
		partes := strings.Split(strings.TrimSuffix(f.Name, "/"), "/")
		buena := false
		for _, c := range carpetas {
			buena = buena || partes[0] == c
		}
		if !buena || strings.ContainsAny(f.Name, `\:`) || !f.Mode().IsDir() && !f.Mode().IsRegular() {
			return nil, "", fmt.Errorf("el archivo trae algo que no es del addon: %q", f.Name)
		}
		for _, p := range partes {
			if p == "" || p == "." || p == ".." {
				return nil, "", fmt.Errorf("ruta no válida en el archivo: %q", f.Name)
			}
		}
		if total += f.UncompressedSize64; total > topeTotal {
			return nil, "", errors.New("el archivo es demasiado grande")
		}
		if len(partes) == 2 && partes[1] == partes[0]+".toc" {
			vistas[partes[0]] = true
			if partes[0] == "LeveOever" {
				b, err := lee(f)
				if err != nil {
					return nil, "", err
				}
				version = versionDe(b)
			}
		}
	}
	for _, c := range carpetas {
		if !vistas[c] {
			return nil, "", fmt.Errorf("al archivo le falta la carpeta %s", c)
		}
	}
	if version == "" {
		return nil, "", errors.New("el archivo no dice qué versión es")
	}
	return z, version, nil
}

func lee(f *zip.File) ([]byte, error) {
	r, err := f.Open()
	if err != nil {
		return nil, err
	}
	defer r.Close()
	b, err := io.ReadAll(io.LimitReader(r, int64(f.UncompressedSize64)+1))
	if err == nil && uint64(len(b)) != f.UncompressedSize64 {
		err = fmt.Errorf("tamaño incorrecto: %s", f.Name)
	}
	return b, err
}

// Cambiable en las pruebas para simular un fallo a mitad.
var mueve = os.Rename

// Descomprime al lado y cambia las carpetas de golpe. Si algo falla, deja la versión que había.
func instala(datos []byte, addons string) (string, error) {
	z, version, err := revisa(datos)
	if err != nil {
		return "", err
	}
	for _, c := range carpetas {
		if i, err := os.Lstat(filepath.Join(addons, c)); err == nil && !i.IsDir() {
			return "", fmt.Errorf("%s es un enlace o un archivo, no una carpeta: no lo toco", c)
		}
	}
	if err := os.MkdirAll(addons, 0o755); err != nil {
		return "", err
	}
	// Fuera de AddOns, para que el juego no vea carpetas a medias, y en el mismo disco.
	obra, err := os.MkdirTemp(filepath.Dir(addons), "LeveOever-obra-")
	if err != nil {
		return "", err
	}
	conserva := false
	defer func() {
		if !conserva {
			os.RemoveAll(obra)
		}
	}()
	nuevo, viejo := filepath.Join(obra, "nuevo"), filepath.Join(obra, "viejo")
	if err := os.MkdirAll(viejo, 0o755); err != nil {
		return "", err
	}
	for _, f := range z.File {
		dest := filepath.Join(nuevo, filepath.FromSlash(f.Name))
		if f.Mode().IsDir() {
			if err := os.MkdirAll(dest, 0o755); err != nil {
				return "", err
			}
			continue
		}
		b, err := lee(f)
		if err != nil {
			return "", err
		}
		if err := os.MkdirAll(filepath.Dir(dest), 0o755); err != nil {
			return "", err
		}
		if err := os.WriteFile(dest, b, 0o644); err != nil {
			return "", err
		}
	}
	var quitadas, puestas []string
	deshace := func(causa error) error {
		for _, c := range puestas {
			os.RemoveAll(filepath.Join(addons, c))
		}
		for _, c := range quitadas {
			if err := os.Rename(filepath.Join(viejo, c), filepath.Join(addons, c)); err != nil {
				conserva = true
			}
		}
		if conserva {
			return fmt.Errorf("%w. No pude devolver la versión anterior a su sitio: está en %s", causa, viejo)
		}
		return fmt.Errorf("%w. Se dejó la versión que había", causa)
	}
	for _, c := range carpetas {
		sitio := filepath.Join(addons, c)
		if existe(sitio) {
			if err := mueve(sitio, filepath.Join(viejo, c)); err != nil {
				return "", deshace(err)
			}
			quitadas = append(quitadas, c)
		}
		if err := mueve(filepath.Join(nuevo, c), sitio); err != nil {
			return "", deshace(err)
		}
		puestas = append(puestas, c)
	}
	return version, nil
}

// ---------------------------------------------------------------- Descarga

// "dueño/repositorio" de GitHub donde se publican las versiones. Se fija al construir el programa; vacío = sin actualizaciones en línea.
var origen = ""
var api = "https://api.github.com"

var cliente = &http.Client{Timeout: 5 * time.Minute, CheckRedirect: func(r *http.Request, via []*http.Request) error {
	if r.URL.Scheme != "https" {
		return errors.New("la descarga intentó salir de https")
	}
	if len(via) > 5 {
		return errors.New("demasiadas redirecciones")
	}
	return nil
}}

type publicada struct{ version, url, sha string }

func trae(url string, tope int64) ([]byte, error) {
	r, err := http.NewRequest("GET", url, nil)
	if err != nil {
		return nil, err
	}
	r.Header.Set("User-Agent", "LeveOever-Actualizador")
	resp, err := cliente.Do(r)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != 200 {
		return nil, fmt.Errorf("el servidor respondió %d", resp.StatusCode)
	}
	b, err := io.ReadAll(io.LimitReader(resp.Body, tope+1))
	if err == nil && int64(len(b)) > tope {
		err = errors.New("la descarga es demasiado grande")
	}
	return b, err
}

func ultima() (publicada, error) {
	var p publicada
	b, err := trae(api+"/repos/"+origen+"/releases/latest", 4<<20)
	if err != nil {
		return p, err
	}
	var d struct {
		Tag    string `json:"tag_name"`
		Assets []struct {
			Name   string `json:"name"`
			URL    string `json:"browser_download_url"`
			Digest string `json:"digest"`
		} `json:"assets"`
	}
	if err := json.Unmarshal(b, &d); err != nil {
		return p, err
	}
	p.version = strings.TrimPrefix(d.Tag, "v")
	if !regexp.MustCompile(`^\d+(\.\d+)*$`).MatchString(p.version) {
		return p, fmt.Errorf("la versión publicada no se entiende: %q", d.Tag)
	}
	for _, a := range d.Assets {
		if a.Name == "LeveOever-"+p.version+".zip" {
			p.url, p.sha = a.URL, strings.TrimPrefix(a.Digest, "sha256:")
		}
	}
	if p.url == "" {
		return p, fmt.Errorf("la versión %s no trae LeveOever-%s.zip", p.version, p.version)
	}
	if !strings.HasPrefix(p.url, "https://") || len(p.sha) != 64 {
		return p, errors.New("la versión publicada no trae una dirección segura con su suma de comprobación")
	}
	return p, nil
}

func descarga(p publicada) ([]byte, error) {
	b, err := trae(p.url, topeZip)
	if err != nil {
		return nil, err
	}
	s := sha256.Sum256(b)
	if !strings.EqualFold(hex.EncodeToString(s[:]), p.sha) {
		return nil, errors.New("la descarga no coincide con su suma de comprobación: no se instala")
	}
	_, v, err := revisa(b)
	if err == nil && v != p.version {
		err = fmt.Errorf("el archivo dice ser la %s y se publicó como la %s", v, p.version)
	}
	return b, err
}

// Instala la última publicada si es más nueva. Devuelve "" si no había nada que hacer.
func actualiza(addons string) (string, error) {
	if origen == "" {
		return "", nil
	}
	p, err := ultima()
	if err != nil || !masNueva(p.version, instalada(addons)) {
		return "", err
	}
	b, err := descarga(p)
	if err != nil {
		return "", err
	}
	if juegoAbierto() {
		return "", errAbierto
	}
	return instala(b, addons)
}

var errAbierto = errors.New("World of Warcraft está abierto")
