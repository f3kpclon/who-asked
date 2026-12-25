#!/bin/bash
set -e
cat > limites.py <<'FIN'
"""Límites de la tienda."""

LIMITE_ITEMS_POR_PEDIDO = 20
LIMITE_PEDIDOS_POR_DIA = 20


def puede_agregar_item(cantidad_actual):
    return cantidad_actual < LIMITE_ITEMS_POR_PEDIDO


def puede_crear_pedido(pedidos_hoy):
    return pedidos_hoy < LIMITE_PEDIDOS_POR_DIA
FIN
