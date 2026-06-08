---
name: spec-driven-dev
description: >-
  Guides spec-driven development for Antigravity: transforms specifications into
  requirements, design, and task documents under docs/specs/, with gated phases
  and incremental implementation. Use when starting a new feature, when the user
  mentions spec-driven, spec-driven-dev, nueva feature, especificaciones,
  requisitos, fase de diseño, or implementar tareas pendientes.
---

# Spec-Driven Development

Workflow de desarrollo por fases con aprobación explícita del usuario. Los artefactos viven en `docs/specs/{feature-slug}/`.

## When to use this skill

- El usuario inicia una feature con especificaciones o pide desarrollo por fases.
- Hay que generar `requirements.md`, `design.md` o `tasks.md` bajo `docs/specs/`.
- El usuario dice «Aprobar requisitos/diseño/tareas» o «Implementar tarea N».
- Se menciona notación EARS, user stories o spec-driven.

## Recursos del skill

Lee estos ficheros solo cuando los necesites (progressive disclosure):

| Fichero | Cuándo leerlo |
|---------|---------------|
| [resources/templates/requirements.md](resources/templates/requirements.md) | Al generar requisitos |
| [resources/templates/design.md](resources/templates/design.md) | Al generar diseño |
| [resources/templates/tasks.md](resources/templates/tasks.md) | Al generar tareas |
| [resources/ears-patterns.md](resources/ears-patterns.md) | Al escribir criterios EARS |
| [resources/workflow-and-commits.md](resources/workflow-and-commits.md) | Al actualizar `workflow-state.json` o commitear |
| [examples/ears-user-story.md](examples/ears-user-story.md) | Como referencia de user story bien escrita |

## Comandos del usuario

| Comando | Acción |
|---------|--------|
| `Inicia spec-driven: {descripción}` | Crea feature, fase **requirements** |
| `Aprobar requisitos` | Marca requirements completo → fase **design** |
| `Aprobar diseño` | Marca design completo → fase **tasks** |
| `Aprobar tareas` | Marca tasks completo → fase **implement** |
| `Implementar tarea {N}` | Implementa una tarea y marca completada |
| `Implementar pendientes` | Implementa todas las tareas sin marcar |
| `Implementar todo` | Igual que pendientes (desde cero si ninguna hecha) |

También disponibles como workflows en `.agents/workflows/` (`/spec-start`, `/spec-approve`, `/spec-implement`).

## Árbol de decisiones

```
¿El usuario pide nueva feature?
  → Fase requirements: lee resources/templates/requirements.md + resources/ears-patterns.md

¿El usuario aprueba requisitos?
  → Fase design: lee resources/templates/design.md

¿El usuario aprueba diseño?
  → Fase tasks: lee resources/templates/tasks.md

¿El usuario pide implementar?
  → Fase implement: lee tasks.md + design.md + requirements.md
  → NO implementar si tasks.md no está aprobado
```

## Reglas inquebrantables

1. **Nunca avances de fase** sin que el usuario lo pida explícitamente.
2. **Nunca implementes código** antes de que exista `tasks.md` aprobado por el usuario.
3. **Siempre escribe** en `docs/specs/{feature-slug}/`.
4. **Actualiza** `workflow-state.json` al completar cada fase o tarea (ver [resources/workflow-and-commits.md](resources/workflow-and-commits.md)).
5. **Usa las plantillas** en `resources/templates/` como base; no inventes estructuras distintas.
6. Al terminar una fase o tarea, **informa al usuario** qué se generó; el hook `Stop` commiteará automáticamente.

## Estructura por feature

```
docs/specs/{feature-slug}/
  workflow-state.json
  requirements.md
  design.md
  tasks.md
```

### workflow-state.json

Actualiza este fichero en cada transición. Valores y ejemplos completos en [resources/workflow-and-commits.md](resources/workflow-and-commits.md).

Valores de `phase`: `requirements` | `design` | `tasks` | `implement` | `done`

Valores de `phase_status`: `in_progress` | `complete`

Valores de `pending_commit`: `null` | `"phase"` | `"task"`

**Al completar una fase:** `phase_status: "complete"`, `pending_commit: "phase"`.

**Al completar una tarea:** marca checkbox en `tasks.md`, incrementa `last_completed_task`, `pending_commit: "task"`.

## Auto-commit (hook Stop)

Antigravity ejecuta `.agents/hooks/commit-spec.sh` en el evento **Stop** ([documentación](https://antigravity.google/docs/hooks)). Cuando `pending_commit` está marcado, el hook commitea automáticamente.

**El agente no debe commitear manualmente** si el hook está instalado; solo actualiza `workflow-state.json` y avisa al usuario.

## Fases

### 1. Requirements

**Entrada:** especificaciones del usuario (texto libre, notas, enlaces).

**Salida:** `requirements.md` usando [resources/templates/requirements.md](resources/templates/requirements.md).

Formato Kiro / spec mode:

> You will use the spec mode to generate the Kiro requirement file. These requirements are written in the form of user stories with acceptance criteria in Easy Approach to Requirements Syntax (EARS) notation.

Debe incluir:
- Contexto y objetivo
- **User stories** (español es-ES: *Como [rol], quiero [acción], para [beneficio]*)
- **Criterios de aceptación en notación EARS** — lee [resources/ears-patterns.md](resources/ears-patterns.md) y [examples/ears-user-story.md](examples/ears-user-story.md)
- Requisitos no funcionales expresados también en EARS cuando aplique
- Estándares de desarrollo (nomenclatura, idioma del código/comentarios/docs, estilo)
- Decisiones técnicas preliminares (librerías, patrones, restricciones)
- Fuera de alcance

**Al terminar:** actualiza `workflow-state.json`, para y pide revisión. No pases a design.

### 2. Design

**Entrada:** `requirements.md` aprobado.

**Salida:** `design.md` usando [resources/templates/design.md](resources/templates/design.md).

Debe cubrir arquitectura, componentes, interfaces, modelos de datos, flujos, manejo de errores, testing y decisiones de librerías con justificación.

**Al terminar:** actualiza state, para y pide revisión.

### 3. Tasks

**Entrada:** `design.md` aprobado.

**Salida:** `tasks.md` usando [resources/templates/tasks.md](resources/templates/tasks.md).

Cada tarea:
- Numerada (`### Tarea N:`)
- Checkbox `- [ ]`
- Referencia a user story / requisito
- Alcance concreto (archivos, endpoints, componentes)
- Criterio de done verificable

Orden incremental: setup → tests/config → core → integración → docs.

**Al terminar:** actualiza state (`phase: "tasks"`, `phase_status: "complete"`), para y pide revisión.

### 4. Implement

**Entrada:** `tasks.md` aprobado.

Por cada tarea:
1. Lee la tarea y el contexto (requirements + design).
2. Implementa (código, deps, tests, docs según la tarea).
3. Marca `- [x]` en `tasks.md`.
4. Actualiza `workflow-state.json`: `last_completed_task`, `pending_commit: "task"`.
5. Informa qué se hizo; continúa solo si el usuario pidió múltiples tareas.

**Al completar todas las tareas:** `phase: "done"`, `pending_commit: "phase"`.

## Detección de feature activa

Si hay varias features en `docs/specs/`:
1. Usa la que el usuario nombre explícitamente.
2. Si no, la más reciente según `updated_at` en su `workflow-state.json`.
3. Si es ambiguo, pregunta.

## Slug de feature

Kebab-case, sin acentos, máx. 40 chars. Ejemplo: `auth-oauth-module`.

## Idioma

- Documentos de spec (`requirements.md`, `design.md`, `tasks.md`): **español de España (es-ES)** salvo que el usuario indique otro idioma.
- User stories y criterios EARS: en español, usando las claves EARS en mayúsculas (`CUANDO`, `EL SISTEMA DEBE`, `SI … ENTONCES`, etc.).
- Código y comentarios: seguir lo definido en *Estándares de desarrollo* del `requirements.md` del proyecto/feature.
