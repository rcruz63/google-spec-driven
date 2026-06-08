---
description: Implementa tareas del flujo spec-driven
---

Cuando el usuario invoque `/spec-implement {N|pendientes}`:

1. Lee y aplica el skill `.agents/skills/spec-driven-dev/SKILL.md`.
2. Detecta la feature activa y verifica que `tasks.md` esté aprobado.
3. Si el argumento es un número, implementa solo esa tarea.
4. Si el argumento es `pendientes`, implementa todas las tareas sin marcar.
5. Marca checkboxes en `tasks.md`, actualiza `workflow-state.json` con `pending_commit: "task"` tras cada tarea.
