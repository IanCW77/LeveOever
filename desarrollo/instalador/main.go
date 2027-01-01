package main

import (
	"bufio"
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

var entrada = bufio.NewReader(os.Stdin)

func pregunta(t string) string {
	fmt.Print(t)
	s, _ := entrada.ReadString('\n')
	return strings.TrimSpace(s)
}
func si(t string) bool {
	r := strings.ToLower(pregunta(t + " (s/n): "))
	return r == "s" || r == "si" || r == "sí"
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
	fmt.Println("No encontré World of Warcraft: Forever.")
	fmt.Println("En Battle.net: engranaje junto a Jugar > Mostrar en el Explorador. Copia aquí la dirección de esa carpeta.")
	for i := 0; i < 5; i++ {
		t := pregunta("Carpeta de World of Warcraft: ")
		if a := addonsEn(t); a != "" {
			return a
		}
		fmt.Println("Ahí no está la carpeta _forever_. Prueba con otra.")
	}
	return ""
}

func quita() error {
	if err := desprograma(); err != nil {
		return err
	}
	for _, n := range []string{"LeveOever-Actualizador.exe", "carpeta.txt", "registro.txt"} {
		if err := os.Remove(filepath.Join(casa(), n)); err != nil && !os.IsNotExist(err) {
			return err
		}
	}
	os.Remove(casa())
	fmt.Println("Actualizaciones automáticas desactivadas. El addon sigue instalado.")
	return nil
}

func conVentana() error {
	_, trae, err := revisa(addonZip)
	if err != nil {
		return err
	}
	fmt.Println("Instalador de LeveOever", trae)
	fmt.Println()
	addons := busca()
	if addons == "" {
		return errors.New("sin la carpeta del juego no puedo instalar")
	}
	fmt.Println("Carpeta:", addons)
	for juegoAbierto() {
		if !si("World of Warcraft está abierto. Ciérralo. ¿Sigo?") {
			return errors.New("instalación cancelada")
		}
	}
	tiene := instalada(addons)
	if masNueva(tiene, trae) {
		fmt.Println("Ya tienes una versión más nueva:", tiene)
	} else {
		v, err := instala(addonZip, addons)
		if err != nil {
			return err
		}
		fmt.Println("Instalada la versión", v)
	}
	var hay []string
	for _, c := range antiguas {
		if i, err := os.Lstat(filepath.Join(addons, c)); err == nil && i.IsDir() {
			hay = append(hay, c)
		}
	}
	if len(hay) > 0 && si("Hay carpetas del nombre antiguo ("+strings.Join(hay, ", ")+"). ¿Las borro?") {
		for _, c := range hay {
			if err := os.RemoveAll(filepath.Join(addons, c)); err != nil {
				return err
			}
		}
	}
	if origen == "" {
		fmt.Println("Esta copia del instalador no tiene un sitio de descargas: para actualizar, usa un instalador más nuevo.")
		return nil
	}
	if v, err := actualiza(addons); err != nil {
		fmt.Println("No pude mirar si hay una versión más nueva:", err)
	} else if v != "" {
		fmt.Println("Actualizado a la", v)
	}
	if !si("¿Actualizar LeveOever automáticamente? Windows mirará cada 2 horas si hay versión nueva") {
		return quita()
	}
	if err := os.MkdirAll(casa(), 0o755); err != nil {
		return err
	}
	exe := filepath.Join(casa(), "LeveOever-Actualizador.exe")
	if err := os.WriteFile(exe, actualizadorExe, 0o755); err != nil {
		return err
	}
	if err := os.WriteFile(archivoCarpeta(), []byte(addons), 0o644); err != nil {
		return err
	}
	if err := programa(exe); err != nil {
		return fmt.Errorf("el addon está instalado, pero no pude activar las actualizaciones: %w", err)
	}
	fmt.Println("Actualizaciones automáticas activadas. Para quitarlas, abre otra vez este instalador y responde n.")
	return nil
}

func main() {
	if silencioso != "" {
		enSilencio()
		return
	}
	err := conVentana()
	if err != nil {
		fmt.Println("\nERROR:", err)
	}
	pregunta("\nPulsa Intro para cerrar.")
	if err != nil {
		os.Exit(1)
	}
}
