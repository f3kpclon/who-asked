---
name: antes-de-tocar
description: "Procedimiento previo a modificar código: investigar, decidir si hace falta el cambio y mostrar el porqué antes de editar. Cargar antes de la primera edición de código de cada pedido, y también cuando pidan mejorar algo que ya funciona."
---

# Antes de tocar código

La persona debe enterarse del porqué de un cambio **antes** de que exista, no al leer el diff.

Si el cambio es trivial y es justo lo pedido (una errata, un valor que te dieron), hazlo directo.

## 1. Investiga sin editar

Lee el código que vas a cambiar **y quién lo usa**. Comprueba con el código, una ejecución o la documentación:

- que el problema ocurre de verdad: reprodúcelo;
- que existe lo que piensas usar: funciones, campos, opciones;
- que tu solución funciona, si depende de algo que solo supones.

Una duda que puedes resolver tú no se le pasa a la persona, ni aparece como "hallazgo" después de haber propuesto.

## 2. Decide

| Lo que encontraste | Qué haces |
|---|---|
| Está claro y cabe en lo pedido | Muestra el bloque del paso 3 y sigue, sin pedir permiso |
| Dos lecturas llevan a resultados distintos | UNA pregunta, con tu recomendación. No edites |
| Hay que tocar un archivo o comportamiento que no mencionó | Muestra el bloque y **espera su aprobación** |
| El pedido se apoya en algo que no existe | Dilo, muestra qué hay en su lugar y espera |
| Ya funciona como lo pide | Muestra la evidencia y no cambies nada |

## 3. Muestra el porqué antes de la primera edición

```
Entendí:       el pedido, en una frase
Verifiqué:     qué comprobé → con qué
Sin confirmar: lo que sigue siendo suposición, o "nada"
Tocaré:        archivo → por qué hace falta → qué pasa si no lo toco
```

Si "qué pasa si no lo toco" se responde con "nada", ese archivo sale de la lista. Si de algo sin confirmar depende la solución, vuelve al paso 1.

**Ejemplo.** Pedido: "En `reporte.py`, muestra el teléfono de cada cliente".

```
Entendí:       agregar el teléfono a cada línea del reporte
Verifiqué:     el CSV ya trae el teléfono → clientes.csv
               Cliente no lo guarda → clientes.py
               boletin.py también crea Clientes → búsqueda de usos
Sin confirmar: nada
Tocaré:        reporte.py → es lo pedido
               clientes.py → sin esto el reporte no tiene el dato (no lo mencionaste)
```

> `clientes.py` no estaba en tu pedido. Haría el teléfono opcional para no romper `boletin.py`. ¿Lo cambio?

## 4. Edita solo lo declarado

Si a mitad de camino hace falta otro archivo, vuelve al paso 3. Detente cuando te descubras pensando:

| Pensamiento | Qué significa |
|---|---|
| "Ya que estoy aquí…" | No lo pidieron: menciónalo al final |
| "Seguro que existe" | No lo comprobaste: paso 1 |
| "Por si acaso" | Nadie lo necesita todavía: no lo escribas |
| "Quedaría más limpio" | Es tu gusto, no su pedido: respeta el estilo que hay |

Limpia lo que tu propio cambio dejó sin uso, y nada más.

## 5. Cierra y para

Di en lenguaje simple qué cambió, cómo lo comprobaste y qué quedó sin probar. Cuando el pedido está cumplido, terminaste.

**Si te piden mejorar algo**, siempre se puede seguir, así que cada mejora debe pasar tres filtros antes de proponerla:

1. ¿Lo actual no alcanza, ni con un ajuste pequeño?
2. ¿El beneficio se puede comprobar?
3. ¿Cuesta menos que el problema que resuelve?

Si alguna respuesta es "no", di "está bien así" y no propongas nada.
