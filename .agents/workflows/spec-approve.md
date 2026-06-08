---
description: Aprueba la fase actual del flujo spec-driven
---

Cuando el usuario invoque `/spec-approve {requisitos|diseño|tareas}`:

1. Lee y aplica el skill `.agents/skills/spec-driven-dev/SKILL.md`.
2. Detecta la feature activa en `docs/specs/`.
3. Según el argumento:
   - `requisitos` → avanza a fase **design** y genera `design.md`
   - `diseño` → avanza a fase **tasks** y genera `tasks.md`
   - `tareas` → avanza a fase **implement** (sin código aún; espera instrucción de implementación)
4. Actualiza `workflow-state.json` con `pending_commit` para que el hook commitee.
5. Pide revisión antes de la siguiente fase.
