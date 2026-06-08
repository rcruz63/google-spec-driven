# google-spec-driven

Desarrollo guiado por especificaciones para **Google Antigravity**: fases con aprobación, documentos en el repo, implementación tarea a tarea y commits automáticos vía hooks.

Adaptado desde [cursor-spec-driven](https://github.com/rcruz63/cursor-spec-driven). El skill sigue la estructura oficial de [Antigravity Skills](https://antigravity.google/docs/skills): `SKILL.md` + `resources/` + `examples/`.

## Qué incluye

| Componente | Ubicación en repo | Se instala en |
|------------|-------------------|---------------|
| **Skill** spec-driven-dev | `skill/spec-driven-dev/` | `~/.gemini/antigravity/skills/` (global, symlink) |
| | | `.agents/skills/` del proyecto (symlink) |
| **Reglas** de proyecto | `project/rules/spec-driven.md` | `.agents/agents.md` |
| **Workflows** | `project/workflows/` | `.agents/workflows/` |
| **Hook** auto-commit | `project/hooks/commit-spec.sh` | `.agents/hooks/` + `.agents/hooks.json` |
| **Plantillas y referencia** | `skill/spec-driven-dev/resources/` | (vía skill, no se copian) |
| **Ejemplos** | `skill/spec-driven-dev/examples/` | (vía skill, no se copian) |
| **Specs** | — | `docs/specs/{feature}/` en cada proyecto |

## Flujo de trabajo

```
Especificaciones del usuario
        ↓
  requirements.md   ← user stories, NFR, estándares, decisiones técnicas
        ↓ (Aprobar requisitos)
    design.md       ← arquitectura, componentes, testing
        ↓ (Aprobar diseño)
     tasks.md       ← tareas numeradas con checkboxes
        ↓ (Aprobar tareas)
  Implementación    ← tarea a tarea o todas las pendientes
        ↓
      done
```

Cada fase y cada tarea completada dispara un commit automático (hook `Stop` de Antigravity).

## Requisitos

- Google Antigravity con [hooks](https://antigravity.google/docs/hooks) y skills habilitados
- `jq` (`brew install jq`) para el auto-commit
- Git en el proyecto destino

## Instalación

### 1. Clonar en cada máquina

```bash
git clone https://github.com/rcruz63/google-spec-driven.git ~/Developer/Cloud/google-spec-driven
cd ~/Developer/Cloud/google-spec-driven
chmod +x scripts/*.sh
```

### 2. Skill global (una vez por máquina)

Instala el skill en las rutas globales de Antigravity como symlink (actualizaciones con `git pull`):

```bash
./scripts/install-personal.sh
```

### 3. Por cada proyecto donde quieras usar el flujo

Desde el repo clonado:

```bash
./scripts/install-project.sh /ruta/a/tu-proyecto
```

O todo en uno (skill global + proyecto):

```bash
./scripts/install-all.sh /ruta/a/tu-proyecto
```

Esto crea:

```
tu-proyecto/
  docs/specs/              # aquí viven las specs
  .agents/
    agents.md              # reglas spec-driven
    skills/spec-driven-dev/
    workflows/
      spec-start.md
      spec-approve.md
      spec-implement.md
    hooks/
      commit-spec.sh
    hooks.json             # evento Stop → auto-commit
```

### 4. Reiniciar Antigravity

Tras instalar hooks, reinicia Antigravity o guarda `hooks.json` para que cargue. Si el skill no aparece con symlinks, añade la ruta absoluta del repo en **Settings → Customizations → Skill Custom Paths**.

## Uso en Antigravity

Abre el proyecto y escribe en el chat:

```
Inicia spec-driven: módulo de autenticación OAuth con Google
```

O usa workflows:

```
/spec-start módulo de autenticación OAuth con Google
```

Revisa y edita `docs/specs/{slug}/requirements.md`, luego:

```
Aprobar requisitos
```

Repite para diseño y tareas:

```
Aprobar diseño
Aprobar tareas
Implementar pendientes
```

## Diferencias respecto a Cursor

| Aspecto | Cursor (cursor-spec-driven) | Antigravity (este repo) |
|---------|----------------------------|-------------------------|
| Skill global | `~/.cursor/skills/` | `~/.gemini/antigravity/skills/` |
| Skill proyecto | (solo global) | `.agents/skills/` |
| Reglas | `.cursor/rules/*.mdc` | `.agents/agents.md` |
| Auto-commit | Hook `stop` en `.cursor/hooks.json` | Hook `Stop` en `.agents/hooks.json` |
| Comandos slash | — | `.agents/workflows/` |

## Estructura del repo

```
google-spec-driven/
├── README.md
├── skill/spec-driven-dev/
│   ├── SKILL.md
│   ├── resources/       # plantillas, patrones EARS, workflow
│   └── examples/        # user stories de referencia
├── project/
│   ├── rules/
│   ├── hooks/
│   ├── workflows/
│   └── docs/specs/
└── scripts/
    ├── install-personal.sh
    ├── install-project.sh
    └── install-all.sh
```

## Auto-commit

El hook lee `docs/specs/{feature}/workflow-state.json`. Cuando el agente marca `pending_commit`:

| Valor | Cuándo | Mensaje de commit |
|-------|--------|-------------------|
| `"phase"` | Fin de requirements, design, tasks o implement completo | `docs(spec): …` o `feat(slug): implementación completa` |
| `"task"` | Tras implementar una tarea | `feat(slug): tarea N - título` |

## Troubleshooting

| Problema | Solución |
|----------|----------|
| No commitea | ¿`jq` instalado? ¿`workflow-state.json` tiene `pending_commit`? Revisa el canal **Hooks** en Antigravity |
| Hook no carga | `hooks.json` debe estar en `.agents/hooks.json`; script ejecutable (`chmod +x`) |
| Conflicto hooks.json | Fusiona manualmente la entrada `spec-driven-commit` de `project/hooks/hooks.json` |

## Licencia

MIT
