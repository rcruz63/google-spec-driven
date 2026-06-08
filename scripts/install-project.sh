#!/usr/bin/env bash
# Instala skill, rules, workflows y docs/specs/ en un proyecto Antigravity.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:-.}"

if [[ ! -d "$TARGET" ]]; then
  echo "Error: directorio no existe: ${TARGET}" >&2
  exit 1
fi

TARGET="$(cd "$TARGET" && pwd)"
echo "Instalando spec-driven (Antigravity) en: ${TARGET}"

# docs/specs/
mkdir -p "${TARGET}/docs/specs"
if [[ ! -f "${TARGET}/docs/specs/.gitkeep" ]]; then
  cp "${REPO_ROOT}/project/docs/specs/.gitkeep" "${TARGET}/docs/specs/.gitkeep" 2>/dev/null || touch "${TARGET}/docs/specs/.gitkeep"
fi

# .agents/skills/ (workspace scope)
mkdir -p "${TARGET}/.agents/skills"
SKILL_DEST="${TARGET}/.agents/skills/spec-driven-dev"
SKILL_SRC="${REPO_ROOT}/skill/spec-driven-dev"

if [[ -L "$SKILL_DEST" ]]; then
  rm "$SKILL_DEST"
elif [[ -d "$SKILL_DEST" && ! -L "$SKILL_DEST" ]]; then
  echo "⚠ Ya existe ${SKILL_DEST} como directorio real; no se sobrescribe."
else
  ln -s "$SKILL_SRC" "$SKILL_DEST"
  echo "✓ Skill enlazado: ${SKILL_DEST}"
fi

# workflows
mkdir -p "${TARGET}/.agents/workflows"
for wf in spec-start spec-approve spec-implement; do
  cp "${REPO_ROOT}/project/workflows/${wf}.md" "${TARGET}/.agents/workflows/${wf}.md"
done
echo "✓ Workflows instalados en .agents/workflows/"

# hooks (auto-commit en evento Stop)
mkdir -p "${TARGET}/.agents/hooks"
cp "${REPO_ROOT}/project/hooks/commit-spec.sh" "${TARGET}/.agents/hooks/commit-spec.sh"
chmod +x "${TARGET}/.agents/hooks/commit-spec.sh"

HOOKS_FILE="${TARGET}/.agents/hooks.json"
HOOKS_SRC="${REPO_ROOT}/project/hooks/hooks.json"
if [[ -f "$HOOKS_FILE" ]]; then
  if command -v jq &>/dev/null; then
    tmp=$(mktemp)
    jq -s '.[0] * .[1]' "$HOOKS_FILE" "$HOOKS_SRC" > "$tmp" && mv "$tmp" "$HOOKS_FILE"
    echo "✓ hooks.json fusionado"
  else
    echo "⚠ hooks.json ya existe; fusiona manualmente spec-driven-commit de project/hooks/hooks.json"
  fi
else
  cp "$HOOKS_SRC" "$HOOKS_FILE"
  echo "✓ hooks.json creado"
fi

# rules → agents.md (append o crear)
RULES_SRC="${REPO_ROOT}/project/rules/spec-driven.md"
AGENTS_FILE="${TARGET}/.agents/agents.md"

if [[ -f "$AGENTS_FILE" ]]; then
  if ! grep -q "Spec-Driven Development" "$AGENTS_FILE" 2>/dev/null; then
    {
      echo ""
      echo "---"
      cat "$RULES_SRC"
    } >> "$AGENTS_FILE"
    echo "✓ Reglas añadidas a .agents/agents.md"
  else
    echo "✓ .agents/agents.md ya contiene reglas spec-driven"
  fi
else
  cp "$RULES_SRC" "$AGENTS_FILE"
  echo "✓ Creado .agents/agents.md"
fi

echo ""
echo "✓ Proyecto configurado."
echo ""
echo "Uso en Antigravity:"
echo '  Inicia spec-driven: {descripción de la feature}'
echo "  o /spec-start {descripción}"
echo ""
echo "Requisito: jq instalado (brew install jq) para auto-commit."
echo "Skill global (opcional): ./scripts/install-personal.sh"
