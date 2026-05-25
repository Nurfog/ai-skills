#!/bin/bash
#
# Script de Instalación de Gemini CLI para la Biblioteca de Skills de Claude
#
# Configura el espacio de trabajo para Gemini CLI generando enlaces simbólicos y un índice.
#
# Uso:
#   ./scripts/gemini-install.sh [--dry-run]
#

set -e

# Configuración
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
GEMINI_SYNC_SCRIPT="$SCRIPT_DIR/sync-gemini-skills.py"

# Colores para la salida
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # Sin color

# Imprimir salida con color
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

# Banner
echo ""
echo "========================================"
echo "  Skills de Claude - Configuración de Gemini CLI"
echo "========================================"
echo ""

# Comprobar Python
if ! command -v python3 &> /dev/null; then
    echo "Error: se requiere python3 para esta configuración."
    exit 1
fi

# Ejecutar el script de sincronización
print_info "Sincronizando skills para Gemini CLI..."
python3 "$GEMINI_SYNC_SCRIPT" "$@"

# Instrucciones post-instalación
echo ""
print_success "¡Configuración de Gemini CLI completada!"
echo ""
echo "Cómo usar estos skills en Gemini CLI:"
echo "--------------------------------------"
echo "1. Activa cualquier skill por nombre:"
echo "   > activate_skill(name=\"senior-architect\")"
echo ""
echo "2. Activa un persona de agente:"
echo "   > activate_skill(name=\"cs-engineering-lead\")"
echo ""
echo "3. Ejecuta un comando personalizado:"
echo "   > activate_skill(name=\"tdd\")"
echo ""
echo "Los skills están indexados en .gemini/skills/ para su descubrimiento."
echo "Cada carpeta de skill contiene sus propias instrucciones en SKILL.md."
echo ""
print_info "Lee GEMINI.md en la raíz para más detalles."
echo ""
