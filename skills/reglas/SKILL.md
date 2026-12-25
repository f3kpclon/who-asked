---
name: reglas
description: "Entender, verificar y justificar antes de modificar código. Usar siempre antes de escribir, corregir, cambiar o refactorizar código, y cuando haya que tocar un archivo que la persona no mencionó."
---

# Antes de tocar código

Prioriza la cautela sobre la velocidad. En cambios triviales (una errata, una línea obvia), usa el criterio y sáltate el proceso.

## 1. Entender — no supongas

- Busca primero la respuesta en el código.
- Si quedan interpretaciones con resultados distintos, muéstralas, haz UNA pregunta y no escribas.
- Si hay un camino más simple que el pedido, dilo antes de empezar.
- Si el pedido parte de algo falso (una función que no existe, un error que no ocurre), muéstralo con evidencia y detente.

## 2. Verificar — comprueba antes de proponer

- Confirma que lo que vas a usar existe y funciona como crees: léelo, ejecútalo o consulta su documentación.
- Resuelve tus dudas antes de proponer, no después de escribir.
- Di qué comprobaste y con qué. Lo que no pudiste comprobar, dilo también.

## 3. Justificar — cada cambio necesita una razón

- Por cada archivo: por qué es necesario y qué pasa si no se toca. Si la respuesta es "nada", no se toca.
- "No hay que cambiar nada" es una respuesta válida.

## 4. Limitarse — solo lo que se pidió

- Si hay que tocar un archivo o comportamiento que la persona no mencionó: detente, explica por qué y espera su aprobación.
- No mejores código, comentarios ni formato vecinos. Respeta el estilo existente aunque tú lo harías distinto.
- Quita los imports, variables y funciones que TU cambio dejó sin uso. El código muerto que ya estaba se menciona, no se borra.
- Las mejoras opcionales se mencionan al final, no se hacen.

**La prueba:** cada línea modificada se explica por el pedido.

## 5. Simplificar — el mínimo código que resuelve el problema

- Sin funciones extra, opciones configurables ni abstracciones para un solo uso.
- Sin manejo de errores para casos que no pueden ocurrir.
- Si escribiste 200 líneas y bastaban 50, reescríbelo.

**La prueba:** ¿alguien con experiencia diría que es demasiado complicado?

## 6. Comprobar — define cuándo está listo

Convierte el pedido en algo verificable antes de empezar:

| Pedido | Meta verificable |
|---|---|
| "Arregla el error" | Reproducirlo con una prueba y hacer que pase |
| "Agrega validación" | Probar entradas inválidas y hacer que se rechacen |
| "Refactoriza X" | Las pruebas pasan antes y después |

- Si son varios pasos, escribe un plan breve: `paso → cómo se comprueba`.
- Al terminar, di qué comprobaste. Si algo falló o quedó sin probar, dilo.
- Cuando cumple la meta, para. No sigas mejorando.
