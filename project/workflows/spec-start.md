---
description: Inicia el flujo spec-driven para una nueva feature
---

Cuando el usuario invoque `/spec-start {descripción}`:

1. Lee y aplica el skill `.agents/skills/spec-driven-dev/SKILL.md`.
2. Crea el directorio `docs/specs/{feature-slug}/` con `workflow-state.json` en fase `requirements`.
3. Genera `requirements.md` a partir de la descripción del usuario y las plantillas del skill.
4. Marca `pending_commit: "phase"` en `workflow-state.json` para que el hook commitee.
5. Pide revisión antes de avanzar a diseño.
