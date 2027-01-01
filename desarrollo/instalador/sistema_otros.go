//go:build !windows

package main

import (
	"errors"
	"os"
)

// Solo para las pruebas: el instalador se entrega para Windows.
var abierto = false

func juegoAbierto() bool    { return abierto }
func posibles() []string    { return []string{os.Getenv("LEVEO_JUEGO")} }
func casa() string          { return os.Getenv("LEVEO_CASA") }
func programa(string) error { return errors.New("solo en Windows") }
func desprograma() error    { return nil }
