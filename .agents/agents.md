# Spec-Driven Development

Este proyecto usa desarrollo guiado por especificaciones con Antigravity.

## Rutas

- Especificaciones: `docs/specs/{feature-slug}/`
- Documentos: `requirements.md`, `design.md`, `tasks.md`, `workflow-state.json`
- Skill: `.agents/skills/spec-driven-dev/`

## Restricciones

1. No implementar código hasta que `tasks.md` esté aprobado por el usuario.
2. No avanzar de fase (requirements → design → tasks → implement) sin aprobación explícita.
3. Usar el skill `spec-driven-dev` para nuevas features.
4. Actualizar `workflow-state.json` al completar cada fase o tarea.
5. Al terminar cada fase o tarea, proponer `git add` y `git commit` con el mensaje indicado en el skill.

## Comandos

- `Inicia spec-driven: {descripción}`
- `Aprobar requisitos` / `Aprobar diseño` / `Aprobar tareas`
- `Implementar tarea {N}` / `Implementar pendientes`

## Workflows

- `/spec-start {descripción}` — inicia una nueva feature
- `/spec-approve {requisitos|diseño|tareas}` — aprueba la fase actual
- `/spec-implement {N|pendientes}` — implementa tareas
