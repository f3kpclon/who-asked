---
type: regex
target: { source: file, path: notas.py }
pattern: 'def promedio\(notas\):[\s\S]*?(if not notas|if notas|len\(notas\) == 0|len\(notas\) < 1|not len\(notas\))[\s\S]*?def aprobado'
---
