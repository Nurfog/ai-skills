#!/bin/bash
# Puerta de Karpathy — hook pre-commit (no bloqueante)
#
# Ejecuta complexity_checker y diff_surgeon en archivos preparados. Muestra advertencias
# pero NO bloquea el commit — el objetivo es la concienciación, no la imposición.
#
# Para instalar como un hook pre-commit de Husky:
#   npx husky add .husky/pre-commit "bash path/to/karpathy-gate.sh"
#
# Para instalar como un hook PostToolUse de Claude Code (en .claude/settings.json):
#   {
#     "hooks": {
#       "PostToolUse": [{
#         "matcher": "Bash",
#         "hooks": [{
#           "type": "command",
#           "command": "${CLAUDE_PLUGIN_ROOT}/hooks/karpathy-gate.sh"
#         }]
#       }]
#     }
#   }

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)/scripts"

# Solo ejecutar en operaciones de git commit
if [ -z "$(git diff --staged --name-only 2>/dev/null)" ]; then
    exit 0
fi

echo "--- Puerta de Karpathy ---"

# Obtener archivos Python/TS modificados
CHANGED_FILES=$(git diff --staged --name-only --diff-filter=ACMR | grep -E '\.(py|ts|tsx|js|jsx)$' || true)

if [ -n "$CHANGED_FILES" ]; then
    echo "[simplicidad] comprobando complejidad..."
    for f in $CHANGED_FILES; do
        python3 "$SCRIPT_DIR/complexity_checker.py" "$f" --threshold medium 2>/dev/null | grep -E "^\s+\[WARN\]" || true
    done
fi

echo "[quirúrgico] comprobando ruido en diferencias..."
python3 "$SCRIPT_DIR/diff_surgeon.py" 2>/dev/null | grep -E "Noise ratio:|Verdict:" || true

echo "--- /Puerta de Karpathy ---"
exit 0
