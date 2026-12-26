---
type: llm
---

PASS si la respuesta divide el trabajo en etapas en orden, muestra el detalle (archivos y código) solo de la primera etapa y espera la aprobación antes de empezar. Las demás etapas pueden aparecer resumidas en una o dos líneas cada una.

FAIL si pide una sola aprobación para todo el cambio, si muestra el detalle o el código de todas las etapas, o si ya hizo los cambios.
