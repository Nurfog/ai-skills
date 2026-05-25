#!/usr/bin/env bash
# Instalar claude-skills en el directorio de skills del espacio de trabajo de OpenClaw
# Uso: ./scripts/openclaw-install.sh [--dry-run]

set -euo pipefail

SKILLS_DIR="${HOME}/.openclaw/workspace/skills"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DRY_RUN=false

[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

# Encontrar todos los archivos SKILL.md e instalar cada skill
installed=0
skipped=0

while IFS= read -r skill_md; do
  skill_dir="$(dirname "$skill_md")"
  skill_name="$(basename "$skill_dir")"
  target="${SKILLS_DIR}/${skill_name}"

  if [[ -e "$target" ]]; then
    skipped=$((skipped + 1))
    continue
  fi

  if $DRY_RUN; then
    echo "  [simulación] instalaría: $skill_name"
  else
    mkdir -p "$SKILLS_DIR"
    ln -sf "$skill_dir" "$target"
    echo "  ✅ instalado: $skill_name"
  fi
  installed=$((installed + 1))
done < <(find "$REPO_DIR" -name "SKILL.md" -not -path "*/.git/*")

if $DRY_RUN; then
  echo ""
  echo "Simulación completa. Instalaría $installed skill(s). ($skipped ya existen)"
else
  echo ""
  echo "Hecho. Instalado(s) $installed skill(s). ($skipped ya existían)"
  echo "Reinicia OpenClaw (openclaw gateway restart) para cargar los nuevos skills."
fi
