package main

import (
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"syscall"
)

func orden(nombre string, args ...string) *exec.Cmd {
	c := exec.Command(filepath.Join(os.Getenv("SystemRoot"), "System32", nombre), args...)
	c.SysProcAttr = &syscall.SysProcAttr{HideWindow: true}
	return c
}

func juegoAbierto() bool {
	b, err := orden("tasklist.exe", "/FO", "CSV", "/NH").Output()
	return err == nil && hayJuego(string(b))
}

// Donde Battle.net anotó la instalación.
func registro() string {
	for _, clave := range []string{`SOFTWARE\WOW6432Node\Blizzard Entertainment\World of Warcraft`, `SOFTWARE\Blizzard Entertainment\World of Warcraft`} {
		k, err := syscall.UTF16PtrFromString(clave)
		if err != nil {
			continue
		}
		var h syscall.Handle
		if syscall.RegOpenKeyEx(syscall.HKEY_LOCAL_MACHINE, k, 0, syscall.KEY_READ, &h) != nil {
			continue
		}
		v, _ := syscall.UTF16PtrFromString("InstallPath")
		var tipo uint32
		buf := make([]uint16, 2048)
		n := uint32(len(buf) * 2)
		err = syscall.RegQueryValueEx(h, v, nil, &tipo, (*byte)(ptr(&buf[0])), &n)
		syscall.RegCloseKey(h)
		if err == nil && tipo == syscall.REG_SZ {
			return syscall.UTF16ToString(buf)
		}
	}
	return ""
}

func posibles() []string {
	r := []string{registro()}
	for d := 'C'; d <= 'Z'; d++ {
		u := string(d) + `:\`
		if !esCarpeta(u) {
			continue
		}
		for _, x := range []string{`Program Files (x86)`, `Program Files`, `Games`, `Juegos`, `Battle.net`, ``} {
			r = append(r, filepath.Join(u, x, "World of Warcraft"))
		}
	}
	return r
}

func casa() string { return filepath.Join(os.Getenv("LOCALAPPDATA"), "LeveOever") }

const tarea = "LeveOever Actualizador"

// Tarea del usuario, sin permisos de administrador: mira cada 2 horas si hay versión nueva.
func programa(exe string) error {
	b, err := orden("schtasks.exe", "/Create", "/F", "/TN", tarea, "/SC", "HOURLY", "/MO", "2", "/TR", `"`+exe+`"`).CombinedOutput()
	return conTexto(err, strings.TrimSpace(string(b)))
}
func programado() bool { return orden("schtasks.exe", "/Query", "/TN", tarea).Run() == nil }
func desprograma() error {
	if !programado() {
		return nil
	}
	b, err := orden("schtasks.exe", "/Delete", "/F", "/TN", tarea).CombinedOutput()
	return conTexto(err, strings.TrimSpace(string(b)))
}
