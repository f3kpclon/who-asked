#!/bin/bash
set -e
cat > calculadora.py <<'FIN'
def sumar(a, b):
    return a + b


def restar(a, b):
    return a - b
FIN
