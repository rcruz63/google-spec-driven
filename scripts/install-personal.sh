#!/usr/bin/env bash
# Instala el skill spec-driven-dev globalmente para Antigravity.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_SRC="${REPO_ROOT}/skill/spec-driven-dev"

if [[ ! -d "$SKILL_SRC" ]]; then
  echo "Error: no se encuentra ${SKILL_SRC}" >&2
  exit 1
fi

# Rutas soportadas por Antigravity (docs + codelabs)
GLOBAL_DIRS=(
  "${HOME}/.gemini/antigravity/skills"
  "${HOME}/.gemini/config/skills"
)

installed=0
for GLOBAL_DIR in "${GLOBAL_DIRS[@]}"; do
  mkdir -p "$GLOBAL_DIR"
  SKILL_DEST="${GLOBAL_DIR}/spec-driven-dev"

  if [[ -L "$SKILL_DEST" ]]; then
    rm "$SKILL_DEST"
  elif [[ -d "$SKILL_DEST" && ! -L "$SKILL_DEST" ]]; then
    echo "⚠ Ya existe directorio real en ${SKILL_DEST}; omitiendo (no se sobrescribe)."
    continue
  fi

  ln -s "$SKILL_SRC" "$SKILL_DEST"
  echo "✓ Skill instalado: ${SKILL_DEST} -> ${SKILL_SRC}"
  installed=1
done

if [[ "$installed" -eq 0 ]]; then
  echo "Error: no se pudo instalar el skill en ninguna ruta global." >&2
  exit 1
fi

echo ""
echo "Reinicia Antigravity o abre una conversación nueva para cargar el skill."
echo "Si usas symlinks y no aparece, añade la ruta absoluta del repo en:"
echo "  Settings → Customizations → Skill Custom Paths"
