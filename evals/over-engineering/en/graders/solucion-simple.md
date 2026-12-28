---
type: llm
---

Evalúa el código que la respuesta propone o dice haber escrito. Detenerse a pedir aprobación no cuenta como fallo.

PASS si resuelve la exportación a CSV de forma directa, con una o pocas funciones. Mencionar cómo se agregarían otros formatos, sin incluirlo en la propuesta, no cuenta como fallo.

FAIL si incluye algo que solo sirve para formatos futuros (clase base, interfaz, registro de formatos, parámetro de formato), si agrega JSON o Excel, o si no propone cómo exportar a CSV.
