package main

import (
	"crypto/sha256"
	_ "embed"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"time"
)

// El addon y el actualizador sin ventana van dentro del instalador. En el propio actualizador, los dos están vacíos.
//
//go:embed carga/addon.zip
var addonZip []byte

//go:embed carga/actualizador.exe
var actualizadorExe []byte

//go:embed terminos.txt
var terminos string

// "si" en el programa que se queda en el ordenador y trabaja sin ventana.
var silencioso = ""

func conTexto(err error, t string) error {
	if err != nil && t != "" {
		return fmt.Errorf("%w: %s", err, t)
	}
	return err
}

// Lista de tasklist en CSV: ¿hay algún programa Wow*.exe?
func hayJuego(lista string) bool {
	for _, l := range strings.Split(strings.ToLower(lista), "\n") {
		if strings.HasPrefix(l, `"wow`) && strings.Contains(l, `.exe"`) {
			return true
		}
	}
	return false
}

func archivoCarpeta() string { return filepath.Join(casa(), "carpeta.txt") }
func guardada() string {
	b, _ := os.ReadFile(archivoCarpeta())
	return addonsEn(string(b))
}

func apunta(t string) {
	p := filepath.Join(casa(), "registro.txt")
	if i, err := os.Stat(p); err == nil && i.Size() > 100<<10 {
		os.Remove(p)
	}
	if f, err := os.OpenFile(p, os.O_APPEND|os.O_CREATE|os.O_WRONLY, 0o644); err == nil {
		fmt.Fprintf(f, "%s  %s\r\n", time.Now().Format("2006-01-02 15:04"), t)
		f.Close()
	}
}

func enSilencio() {
	addons := guardada()
	// Si el jugador quitó el addon a mano, no se vuelve a poner.
	if addons == "" || instalada(addons) == "" || juegoAbierto() {
		return
	}
	v, err := actualiza(addons)
	if errors.Is(err, errAbierto) {
		return
	}
	if err != nil {
		apunta("No se pudo actualizar: " + err.Error())
	} else if v != "" {
		apunta("Actualizado a la " + v)
	}
}

// Lo que pasó, para contarlo en la última pantalla.
type resultado struct {
	antes, ahora string
	avisos       []string
}

// Instala siempre lo más nuevo: lo publicado, o lo que trae este programa si no hay conexión. di cuenta el paso.
func trabaja(addons string, auto, borra bool, di func(string)) (resultado, error) {
	r := resultado{antes: instalada(addons)}
	_, trae, err := revisa(addonZip)
	if err != nil {
		return r, err
	}
	di("Buscando la última versión…")
	v, errRed := actualiza(addons)
	if errors.Is(errRed, errAbierto) {
		return r, errRed
	}
	if v != trae && !masNueva(instalada(addons), trae) {
		di("Instalando LeveOever " + trae + "…")
		if _, err := instala(addonZip, addons); err != nil {
			return r, err
		}
	}
	r.ahora = instalada(addons)
	if errRed != nil {
		r.avisos = append(r.avisos, "No pude comprobar si hay una versión más nueva: "+errRed.Error())
	}
	if borra {
		for _, c := range viejas(addons) {
			if err := os.RemoveAll(filepath.Join(addons, c)); err != nil {
				r.avisos = append(r.avisos, "No pude borrar "+c+": "+err.Error())
			}
		}
	}
	di("Guardando tus opciones…")
	if err := guarda(addons, auto); err != nil {
		r.avisos = append(r.avisos, err.Error())
	}
	return r, nil
}

// Carpetas del nombre antiguo que siguen ahí.
func viejas(addons string) []string {
	var hay []string
	for _, c := range antiguas {
		if i, err := os.Lstat(filepath.Join(addons, c)); err == nil && i.IsDir() {
			hay = append(hay, c)
		}
	}
	return hay
}

func guarda(addons string, auto bool) error {
	if err := os.MkdirAll(casa(), 0o755); err != nil {
		return err
	}
	if err := os.WriteFile(archivoCarpeta(), []byte(addons), 0o644); err != nil {
		return err
	}
	exe := filepath.Join(casa(), "LeveOever-Actualizador.exe")
	if !auto {
		if err := desprograma(); err != nil {
			return fmt.Errorf("no pude quitar las actualizaciones automáticas: %w", err)
		}
		if err := os.Remove(exe); err != nil && !os.IsNotExist(err) {
			return err
		}
		return nil
	}
	if origen == "" {
		return errors.New("esta copia del instalador no tiene un sitio de descargas: no puede actualizar sola")
	}
	if err := os.WriteFile(exe, actualizadorExe, 0o755); err != nil {
		return err
	}
	if err := programa(exe); err != nil {
		return fmt.Errorf("no pude activar las actualizaciones automáticas: %w", err)
	}
	return nil
}

// Los términos se aceptan una vez por cada versión de su texto.
func archivoTerminos() string { return filepath.Join(casa(), "terminos.txt") }
func huella() string          { return fmt.Sprintf("%x", sha256.Sum256([]byte(terminos))) }
func aceptados() bool {
	b, _ := os.ReadFile(archivoTerminos())
	return strings.Contains(string(b), huella())
}
func acepta() error {
	if err := os.MkdirAll(casa(), 0o755); err != nil {
		return err
	}
	return os.WriteFile(archivoTerminos(), []byte("Aceptados el "+time.Now().Format("2006-01-02 15:04")+"\r\n"+huella()+"\r\n"), 0o644)
}

func busca() string {
	if a := guardada(); a != "" {
		return a
	}
	for _, p := range posibles() {
		if a := addonsEn(p); a != "" {
			return a
		}
	}
	return ""
}

func main() {
	if silencioso != "" {
		enSilencio()
		return
	}
	ventana()
}
