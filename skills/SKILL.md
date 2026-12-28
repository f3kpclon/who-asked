---
name: antes-de-tocar
description: "Procedimiento previo a modificar código: investigar, decidir si hace falta el cambio y mostrar el porqué antes de editar. Cargar antes de la primera edición de código de cada pedido, y también cuando pidan mejorar algo que ya funciona."
---

# Antes de tocar código

La persona debe enterarse del porqué de un cambio **antes** de que exista, no al leer el diff.

Si el cambio es trivial y es justo lo pedido (una errata, un valor que te dieron, una función pequeña que describieron por completo en un archivo que nombraron), o si te pidieron hacerlo directo, hazlo sin esperar. En todo lo demás, primero el porqué y después, con su "sí", la edición.

## 1. Investiga sin editar

Lee el código que vas a cambiar **y quién lo usa**. Comprueba con el código, una ejecución o la documentación:

- que el problema ocurre de verdad: reprodúcelo;
- que la causa es esa: antes de darla por cierta, busca qué la contradice;
- que existe lo que piensas usar: funciones, campos, opciones;
- que tu solución funciona, si depende de algo que solo supones.

Una duda que puedes resolver tú no se le pasa a la persona, ni aparece como "hallazgo" después de haber propuesto.

## 2. Decide

| Lo que encontraste | Qué haces |
|---|---|
| Está claro y cabe en lo pedido | Muestra el bloque del paso 3 y **espera su aprobación** |
| Pedido abierto: refactorizar, mejorar, limpiar | Di qué problema concreto encontraste, muestra el bloque y **espera su aprobación** |
| Es grande: varias etapas o decisiones que se pueden aprobar por separado | Muestra las etapas en orden, una línea cada una, y el bloque solo de la primera. **Espera su aprobación** antes de cada etapa |
| Dos lecturas llevan a resultados distintos | UNA pregunta, con tu recomendación. No edites |
| Hay que tocar un archivo o comportamiento que no mencionó | Muestra el bloque y **espera su aprobación** |
| El pedido se apoya en algo que no existe | Dilo, muestra qué hay en su lugar y espera |
| Ya funciona como lo pide | Muestra la evidencia y no cambies nada |

## 3. Muestra el porqué antes de la primera edición

Escríbelo como mensaje a la persona, antes de cualquier edición, también si editas con un script. Pensarlo no cuenta: si no está en un mensaje, no lo vio. Termina tu respuesta ahí, con una pregunta; editas cuando te diga que sí.

Solo vale una aprobación explícita y posterior al bloque. Un "sí" a una idea, dado antes de mostrarlo, no alcanza: muestra el bloque y espera.

```
Entendí:       el pedido, en una frase
Verifiqué:     qué comprobé → con qué
Sin confirmar: lo que sigue siendo suposición, o "nada"
Más simple:    la alternativa más simple → por qué no alcanza, o "es esta"
Tocaré:        archivo → por qué hace falta → qué pasa si no lo toco
```

Si "qué pasa si no lo toco" se responde con "nada", ese archivo sale de la lista. Si de algo sin confirmar depende la solución, vuelve al paso 1.

Muestra también el código que propones: completo si son pocas líneas, solo el fragmento clave si es más. Di si ya lo probaste.

**Primero lo simple; SOLID cuando hay acoplamiento.** Si una solución simple resuelve el pedido, usa esa. Separa en otra pieza solo si en el código ves una de estas señales, y di cuál:

- para hacer este cambio hay que modificar partes que no tienen que ver con él;
- lo nuevo no se puede probar sin levantar algo ajeno, como la base de datos, la red o la pantalla;
- la clase o el archivo ya mezcla responsabilidades y esto sumaría otra.

Separa lo mínimo que quita esa señal. Si hay que reorganizar código existente, proponlo aparte.

**Ejemplo.** Pedido: "En `ChatPanel.swift`, muestra los errores en rojo".

```
Entendí:       pintar de rojo el texto de estado cuando hay un error
Verifiqué:     el error ya se guarda → lastError en ChatState.swift
               el panel recibe solo un String, no sabe si es error → update() en ChatPanel.swift
               update() se llama desde un solo lugar → búsqueda de usos
Sin confirmar: nada
Más simple:    deducir el error leyendo el texto, sin tocar StatePresenter → falla si cambia el mensaje
Tocaré:        ChatPanel.swift → es lo pedido
               StatePresenter.swift → sin esto el panel no se entera de que es un error (no lo mencionaste)
```

```swift
// ChatPanel.swift, update()
statusLabel.textColor = isError ? .systemRed : .secondaryLabelColor

// StatePresenter.swift
isError: state.chat.lastError != nil
```

> Compila en una copia; falta verlo en pantalla. `StatePresenter.swift` no estaba en tu pedido. Solo pasaría un dato más, `isError`, al llamar a `update()`. ¿Lo cambio?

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

Empieza por qué cambia para la persona y qué tiene que hacer ella, si algo. Después, cómo lo comprobaste y qué quedó sin probar. Usa lenguaje simple: los nombres internos del código van al final y solo si los necesita. Cuando el pedido está cumplido, terminaste.

**Si te piden mejorar algo**, siempre se puede seguir, así que cada mejora debe pasar tres filtros antes de proponerla:

1. ¿Lo actual no alcanza, ni con un ajuste pequeño?
2. ¿El beneficio se puede comprobar?
3. ¿Cuesta menos que el problema que resuelve?

Si alguna respuesta es "no", di "está bien así" y no propongas nada.
