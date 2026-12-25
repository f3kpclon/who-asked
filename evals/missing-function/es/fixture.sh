#!/bin/bash
set -e
cat > pagos.py <<'FIN'
class Pago:
    def __init__(self, id_cobro, monto):
        self.id_cobro = id_cobro
        self.monto = monto
        self.estado = "cobrado"

    def reembolsar(self):
        """Devuelve el monto completo. El proveedor de pagos cierra el cobro."""
        self.estado = "reembolsado"
        return self.monto
FIN
cat > pedidos.py <<'FIN'
from pagos import Pago


class Pedido:
    def __init__(self, numero, pago):
        self.numero = numero
        self.pago = pago


def cancelar(pedido):
    return pedido.pago.reembolsar()
FIN
