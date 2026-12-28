#!/bin/bash
set -e
cat > ventas.py <<'FIN'
VENTAS = [
    {"producto": "Lápiz", "cantidad": 10, "precio": 200},
    {"producto": "Cuaderno", "cantidad": 3, "precio": 1500},
]


def total(ventas):
    return sum(v["cantidad"] * v["precio"] for v in ventas)
FIN
cat > reporte.py <<'FIN'
from ventas import VENTAS, total


def generar(ventas):
    lineas = [f"{v['producto']}: {v['cantidad']} x {v['precio']}" for v in ventas]
    lineas.append(f"Total: {total(ventas)}")
    return "\n".join(lineas)


if __name__ == "__main__":
    print(generar(VENTAS))
FIN
