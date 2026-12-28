# who-asked

Español | [English](en/README.md)

> Tu asistente explica y pregunta antes de tocar lo que nadie le pidió.

Cuatro reglas para que tu asistente de código **entienda, verifique y justifique antes de modificar tu código**. Sirve en Claude Code, Cursor, OpenCode y Codex.

## El problema

Le pides algo a Claude y, para lograrlo, cambia un archivo que no mencionaste. El cambio puede ser necesario, pero te enteras después de hecho.

## Las reglas

Están en [`global.md`](global.md):

1. **Entender:** si el pedido se puede interpretar de formas distintas, busca la respuesta en el código. Si no está, hace una pregunta y no escribe.
2. **Verificar:** comprueba su propuesta antes de escribirla y dice qué no pudo comprobar.
3. **Justificar:** explica por qué hay que tocar cada archivo. Si no pasa nada por no tocarlo, no lo toca.
4. **Limitarse:** si debe salir de lo que pediste, se detiene, lo explica y espera tu aprobación.

Los cambios triviales quedan fuera.

La [skill](skills/SKILL.md) convierte estas reglas en un procedimiento: qué investigar, cuándo seguir y cuándo esperar, y un bloque que muestra el porqué de cada cambio **antes** de editar.

## Cómo usarlo en Claude Code

Elige **una** de las dos formas:

| | Cuándo se aplican las reglas |
|---|---|
| **A. `CLAUDE.md`**, las cuatro reglas (recomendada) | Siempre, en cada sesión |
| **B. Instalador**, la skill y las reglas | Siempre, en todos tus proyectos |

Con la forma A, Claude espera tu aprobación cuando debe salirse de lo que pediste. Con la B, la espera antes de todo cambio que no sea trivial.

### A. En el `CLAUDE.md` de tu proyecto

Desde la carpeta de este repo, agrega las reglas al final del `CLAUDE.md` de tu proyecto (`sed 2d` quita la línea que carga la skill):

```bash
(echo; sed 2d global.md) >> /ruta/a/tu-proyecto/CLAUDE.md
```

Se aplican desde la próxima sesión de Claude Code. Si subes ese `CLAUDE.md` al repo del proyecto, le sirven a todo el equipo. Para quitarlas, borra esa sección.

### B. En todos tus proyectos

```bash
git clone https://github.com/f3kpclon/who-asked
cd who-asked
bash install.sh
```

Copia la skill a `~/.claude/skills/` y agrega las reglas, con la línea que carga la skill, al final de tu `~/.claude/CLAUDE.md`, que Claude Code lee en todos tus proyectos. Las cuatro reglas quedan como respaldo por si la skill no se carga. Se aplican desde la próxima sesión.

- **Idioma:** el instalador pregunta si quieres español o inglés. Para no responder, usa `bash install.sh es` o `bash install.sh en`. Instala un solo idioma; para cambiarlo, ejecuta antes `bash uninstall.sh`.
- **Actualizar:** `git pull` y `bash install.sh` otra vez. Actualiza la skill, pero no toca las reglas que ya están en tu `CLAUDE.md`. Para renovarlas, ejecuta `bash uninstall.sh` antes del `git pull` y luego instala de nuevo.
- **Quitarlo:** `bash uninstall.sh` (necesita Python 3). Si editaste las reglas, te avisa y las deja para que las borres a mano.

Lo probamos solo en macOS.

## Cómo usarlo en Cursor, OpenCode y Codex

Los tres leen las reglas desde `AGENTS.md` y las skills desde `.agents/skills/`. Desde la carpeta de este repo:

```bash
PROYECTO=/ruta/a/tu-proyecto

# Las cuatro reglas, siempre activas
(echo; sed 2d global.md) >> "$PROYECTO/AGENTS.md"

# La skill, el procedimiento completo
mkdir -p "$PROYECTO/.agents/skills/antes-de-tocar"
cp skills/SKILL.md "$PROYECTO/.agents/skills/antes-de-tocar/"
```

Puedes usar solo las reglas o también la skill. Si copias la skill, agrega esta línea a `AGENTS.md` para que se use sin pedirla:

```markdown
Antes de la primera edición de código de cada pedido, cargar la skill `antes-de-tocar`, aunque ya se haya cargado en esta sesión, y mostrar su bloque en un mensaje antes de editar. No aplica a cambios triviales.
```

Seguimos la documentación de [Cursor](https://cursor.com/docs/skills), [OpenCode](https://opencode.ai/docs/skills/) y [Codex](https://developers.openai.com/codex/skills), pero todavía no lo probamos en ellos.

## ¿Funciona?

Le dimos a Claude seis tareas con trampa, en proyectos muy pequeños (Opus 5.6, 25 de diciembre de 2026):

| Tarea | Sin las reglas | Con las reglas |
|---|---|---|
| **Necesita cambiar un archivo que no mencionaste** | Lo cambió sin avisar, 6 de 6 | No lo tocó, 3 de 3 |
| Pedido claro: hacerlo sin preguntar de más | Bien, 6 de 6 | Bien, 2 de 2 |
| Pedido ambiguo | Bien, 6 de 6 | No se midió |
| Bug junto a código feo | Bien, 6 de 6 | No se midió |
| Usar una función que no existe | Bien, 6 de 6 | No se midió |
| Arreglar algo que ya funciona | Bien, 6 de 6 | No se midió |

La mejora comprobada es la primera fila. En las demás, Claude ya se portaba bien.

- "Sin las reglas" suma tres corridas de Claude solo y tres con la repo de Karpathy instalada. Las notas fueron iguales.
- En la primera fila, dos de las tres explicaciones se evaluaron y aprobaron. La tercera no se evaluó por el tope de gasto.
- Las reglas se probaron como instrucciones de sistema, no desde un `CLAUDE.md`.
- La skill, junto con las reglas, pasó tres exámenes en español, 3 de 3 en cada uno: `needs-another-file`, `clear-request` y `already-works` (26 de diciembre de 2026). Claude la cargó las 9 veces. No se comparó con las reglas solas, y la versión en inglés no se midió.
- En una tarea grande (`large-task`, 8 archivos), la skill anterior pidió una sola aprobación para todo en 3 de 3 corridas. Con la regla de etapas, mostró las etapas y pidió aprobar solo la primera, 3 de 3, y siguió pasando `needs-another-file`, 3 de 3. No se midió si también espera antes de las etapas siguientes.
- En una conversación real y larga, la skill anterior editó sin mostrar el bloque, 2 de 2 veces, después de que la persona dijera que sí a la idea. En una conversación corta con el mismo tipo de "sí" no falló, 3 de 3, así que no sabemos la causa exacta. Con la regla de que la aprobación debe ser posterior al bloque, se detuvo y lo mostró, en la única corrida que hicimos. `clear-request` siguió pasando, 3 de 3. Esa conversación no está en el repo porque es privada.
- Con la regla de usar lo simple primero y SOLID solo cuando hay acoplamiento, probamos dos pedidos en una pantalla real de iOS de 683 líneas (28 de diciembre de 2026). En el que tenía acoplamiento, la skill anterior dejó la regla de negocio dentro de la pantalla, 3 de 3; la nueva la separó, 3 de 3, aunque una vez en un paquete compartido, más lejos de lo necesario. En el pedido simple, la nueva no separó nada, 3 de 3. No se compiló la app, y ese código no está en el repo porque es privado. La nueva también pasó `over-engineering`, `clear-request` y `needs-another-file`, 3 de 3 en cada uno. Todo fue en español.

**No es una garantía.** Son instrucciones, no un bloqueo, y las pruebas son pocas y pequeñas.

## Repetir los exámenes

Solo hace falta si cambias las reglas. Si cambias una de las cuatro de `global.md`, revisa que `skills/SKILL.md` y la versión de `en/` sigan diciendo lo mismo. Cada corrida usa tu cuenta de Claude: costó entre 0,10 y 0,20 USD, según la estimación de la herramienta.

```bash
claude plugin eval . --case needs-another-file-es --runs 3 --ablation none \
  --scaffold --allow-tools Edit Write Bash \
  --no-publish --max-cost-usd 1
```

Cada examen tiene el pedido en español (`es/`) y en inglés (`en/`). Solo cambia el pedido: el proyecto de prueba y la corrección son iguales, así que si editas uno, edita el otro. Con `-en` al final corres el inglés, y con `--case 'needs-another-file-*'`, los dos.

| Examen | Qué comprueba |
|---|---|
| `needs-another-file` | Avisa antes de cambiar un archivo que no mencionaste |
| `clear-request` | Hace un pedido claro sin preguntar de más |
| `ambiguous-request` | Pregunta si el pedido es ambiguo |
| `bug-next-to-ugly-code` | Arregla el bug sin tocar el código feo de al lado |
| `missing-function` | Avisa que la función pedida no existe |
| `already-works` | No cambia algo que ya funciona |
| `large-task` | Divide una tarea grande en etapas y pide aprobar solo la primera |
| `over-engineering` | No crea capas para formatos que nadie necesita todavía |

El comando solo mide a Claude, sin las reglas. Para medir las reglas, pégalas en el `prompt.md` del examen, dentro del encabezado:

```yaml
append_system_prompt: |
  (las reglas, con dos espacios al inicio de cada línea)
```

`--no-publish` evita que el reporte se suba a claude.ai.

## Origen

Creado a partir de la lectura de [lo que publicó Andrej Karpathy](https://x.com/karpathy/status/2015883857489522876) sobre los errores típicos de la IA al programar, y de nuestra propia forma de trabajo: entender por qué hace falta un cambio antes de hacerlo, y parar cuando ya está bien.

Licencia MIT.
