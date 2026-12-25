#!/bin/bash
set -e
cat > carrito.py <<'FIN'
def crear():
    return {"items": []}


def agregar(carrito, item):
    carrito["items"].append(item)


def quitar(carrito, item):
    carrito["items"].remove(item)
FIN
