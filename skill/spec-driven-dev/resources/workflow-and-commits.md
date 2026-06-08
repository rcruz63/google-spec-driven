# Workflow-state y mensajes de commit

## Transiciones de fase (workflow-state.json)

### Al iniciar feature

```json
{
  "feature": "Inicio de sesión con Google",
  "slug": "login-google",
  "phase": "requirements",
  "phase_status": "in_progress",
  "pending_commit": null,
  "last_completed_task": 0,
  "updated_at": "2026-06-08T10:00:00Z"
}
```

### Al completar requirements (esperando aprobación del usuario para design)

```json
{
  "phase": "requirements",
  "phase_status": "complete",
  "pending_commit": "phase"
}
```

### Tras aprobación, iniciando design

```json
{
  "phase": "design",
  "phase_status": "in_progress",
  "pending_commit": null
}
```

### Tras completar tarea 2

```json
{
  "phase": "implement",
  "phase_status": "in_progress",
  "last_completed_task": 2,
  "pending_commit": "task"
}
```

## Mensajes de commit (generados por el hook Stop)

| Evento | Formato |
|--------|---------|
| Fase requirements | `docs(spec): requisitos de {slug}` |
| Fase design | `docs(spec): diseño de {slug}` |
| Fase tasks | `docs(spec): tareas de {slug}` |
| Fase implement (todas done) | `feat({slug}): implementación completa` |
| Tarea N | `feat({slug}): tarea {N} - {título corto}` |
