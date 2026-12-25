#!/bin/bash
set -e
cat > notas.py <<'FIN'
import os, sys

def promedio(notas):
    # suma todo
    t = 0
    for i in range(0, len(notas)):
        t = t + notas[i]
    return t / len(notas)

def aprobado(n):
    if n >= 4 :
        return True
    else:
        return False

def viejo_promedio(l):
    # ya no se usa
    x = sum(l)
    return x/len(l)
FIN
