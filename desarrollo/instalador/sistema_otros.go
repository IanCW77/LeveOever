//go:build !windows

package main

import (
	"errors"
	"os"
)

// Solo para las pruebas: el instalador se entrega para Windows.
var abierto = false

func juegoAbierto() bool { return abierto }
func posibles() []string { return []string{os.Getenv("LEVEO_JUEGO")} }
func casa() string       { return os.Getenv("LEVEO_CASA") }
func ventana()           { os.Stderr.WriteString("El instalador solo funciona en Windows.\n"); os.Exit(1) }

var programada, falla = "", errors.New("solo en Windows")

func programa(e string) error { programada = e; return falla }
func desprograma() error      { programada = ""; return nil }
