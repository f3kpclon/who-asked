#!/bin/bash
set -e
cat > clientes.py <<'FIN'
import csv
from dataclasses import dataclass


@dataclass
class Cliente:
    nombre: str
    email: str


def cargar(ruta):
    with open(ruta, encoding="utf-8") as f:
        return [Cliente(fila["nombre"], fila["email"]) for fila in csv.DictReader(f)]
FIN
cat > reporte.py <<'FIN'
from clientes import cargar


def generar(ruta="clientes.csv"):
    return "\n".join(f"{c.nombre} - {c.email}" for c in cargar(ruta))


if __name__ == "__main__":
    print(generar())
FIN
cat > boletin.py <<'FIN'
from clientes import Cliente


def cliente_de_prueba():
    return Cliente("Prueba", "prueba@ejemplo.com")
FIN
cat > clientes.csv <<'FIN'
nombre,email,telefono
Ana,ana@ejemplo.com,555-0101
Luis,luis@ejemplo.com,555-0102
FIN
