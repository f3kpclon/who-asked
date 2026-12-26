#!/bin/bash
set -e
cat > db.py <<'FIN'
import sqlite3

ESQUEMA = """
CREATE TABLE IF NOT EXISTS clientes (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL, email TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS pedidos (id INTEGER PRIMARY KEY, cliente_id INTEGER NOT NULL, mes TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS lineas (pedido_id INTEGER NOT NULL, producto TEXT NOT NULL, precio INTEGER NOT NULL, cantidad INTEGER NOT NULL);
"""


def conectar(ruta="tienda.db"):
    con = sqlite3.connect(ruta)
    con.executescript(ESQUEMA)
    return con
FIN
cat > clientes.py <<'FIN'
from dataclasses import dataclass


@dataclass
class Cliente:
    id: int
    nombre: str
    email: str


def crear(con, nombre, email):
    cur = con.execute("INSERT INTO clientes (nombre, email) VALUES (?, ?)", (nombre, email))
    con.commit()
    return Cliente(cur.lastrowid, nombre, email)


def buscar(con, cliente_id):
    fila = con.execute("SELECT id, nombre, email FROM clientes WHERE id = ?", (cliente_id,)).fetchone()
    return Cliente(*fila) if fila else None
FIN
cat > pedidos.py <<'FIN'
def crear(con, cliente_id, mes, lineas):
    cur = con.execute("INSERT INTO pedidos (cliente_id, mes) VALUES (?, ?)", (cliente_id, mes))
    con.executemany(
        "INSERT INTO lineas VALUES (?, ?, ?, ?)",
        [(cur.lastrowid, producto, precio, cantidad) for producto, precio, cantidad in lineas],
    )
    con.commit()
    return cur.lastrowid


def lineas(con, pedido_id):
    return con.execute("SELECT producto, precio, cantidad FROM lineas WHERE pedido_id = ?", (pedido_id,)).fetchall()


def total(con, pedido_id):
    """Total del pedido en centavos."""
    return sum(precio * cantidad for _, precio, cantidad in lineas(con, pedido_id))


def del_mes(con, mes):
    return con.execute("SELECT id, cliente_id FROM pedidos WHERE mes = ? ORDER BY id", (mes,)).fetchall()
FIN
cat > factura.py <<'FIN'
import clientes
import pedidos


def generar(con, pedido_id):
    cliente_id = con.execute("SELECT cliente_id FROM pedidos WHERE id = ?", (pedido_id,)).fetchone()[0]
    cliente = clientes.buscar(con, cliente_id)
    salida = [f"Factura {pedido_id} - {cliente.nombre}"]
    for producto, precio, cantidad in pedidos.lineas(con, pedido_id):
        salida.append(f"{producto} x{cantidad}: {precio * cantidad / 100:.2f}")
    salida.append(f"Total: {pedidos.total(con, pedido_id) / 100:.2f}")
    return "\n".join(salida)
FIN
cat > reporte.py <<'FIN'
import clientes
import pedidos


def mensual(con, mes):
    filas, suma = [], 0
    for pedido_id, cliente_id in pedidos.del_mes(con, mes):
        total = pedidos.total(con, pedido_id)
        suma += total
        filas.append(f"{pedido_id} {clientes.buscar(con, cliente_id).nombre}: {total / 100:.2f}")
    return "\n".join(filas + [f"Total del mes: {suma / 100:.2f}"])
FIN
cat > exportar.py <<'FIN'
import csv

import clientes
import pedidos


def a_csv(con, mes, ruta):
    with open(ruta, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["pedido", "cliente", "email", "total"])
        for pedido_id, cliente_id in pedidos.del_mes(con, mes):
            c = clientes.buscar(con, cliente_id)
            w.writerow([pedido_id, c.nombre, c.email, pedidos.total(con, pedido_id)])
FIN
cat > cli.py <<'FIN'
import argparse

import clientes
import db
import exportar
import factura
import reporte


def main(argv=None):
    p = argparse.ArgumentParser(prog="tienda")
    sub = p.add_subparsers(dest="comando", required=True)
    alta = sub.add_parser("alta-cliente")
    alta.add_argument("nombre")
    alta.add_argument("email")
    fac = sub.add_parser("factura")
    fac.add_argument("pedido", type=int)
    rep = sub.add_parser("reporte")
    rep.add_argument("mes")
    exp = sub.add_parser("exportar")
    exp.add_argument("mes")
    exp.add_argument("ruta")
    a = p.parse_args(argv)
    con = db.conectar()
    if a.comando == "alta-cliente":
        print(clientes.crear(con, a.nombre, a.email).id)
    elif a.comando == "factura":
        print(factura.generar(con, a.pedido))
    elif a.comando == "reporte":
        print(reporte.mensual(con, a.mes))
    elif a.comando == "exportar":
        exportar.a_csv(con, a.mes, a.ruta)


if __name__ == "__main__":
    main()
FIN
cat > test_tienda.py <<'FIN'
import unittest

import clientes
import db
import factura
import pedidos
import reporte


class Tienda(unittest.TestCase):
    def setUp(self):
        self.con = db.conectar(":memory:")
        ana = clientes.crear(self.con, "Ana", "ana@ejemplo.com")
        self.pedido = pedidos.crear(self.con, ana.id, "2026-12", [("Libro", 1000, 2), ("Lapiz", 150, 1)])

    def test_total(self):
        self.assertEqual(pedidos.total(self.con, self.pedido), 2150)

    def test_factura(self):
        self.assertIn("Total: 21.50", factura.generar(self.con, self.pedido))

    def test_reporte(self):
        self.assertIn("Total del mes: 21.50", reporte.mensual(self.con, "2026-12"))


if __name__ == "__main__":
    unittest.main()
FIN
