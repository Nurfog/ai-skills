#!/bin/bash
#
# Script de Instalación de Codex para la Biblioteca de Skills de Claude
#
# Instala skills de este repositorio en tu directorio local de skills de Codex.
# Sigue los enlaces simbólicos para copiar los contenidos reales del skill.
#
# Uso:
#   ./scripts/codex-install.sh [--all | --category <nombre> | --skill <nombre>]
#
# Opciones:
#   --all             Instalar todos los skills (por defecto)
#   --category <nombre> Instalar skills de una categoría específica
#   --skill <nombre>  Instalar un único skill por nombre
#   --list            Listar skills y categorías disponibles
#   --dry-run         Mostrar qué se instalaría sin realizar cambios
#   --help            Mostrar este mensaje de ayuda
#
# Ejemplos:
#   ./scripts/codex-install.sh                    # Instala todos los skills
#   ./scripts/codex-install.sh --category marketing
#   ./scripts/codex-install.sh --skill content-creator
#   ./scripts/codex-install.sh --list
#

set -e

# Configuración
CODEX_SKILLS_DIR="${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
CODEX_SKILLS_SRC="$REPO_ROOT/.codex/skills"
CODEX_INDEX="$REPO_ROOT/.codex/skills-index.json"

# Colores para la salida
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Imprimir salida con color
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Mostrar ayuda
show_help() {
    head -35 "$0" | tail -30
    exit 0
}

# Comprobar requisitos previos
check_prerequisites() {
    if [[ ! -d "$CODEX_SKILLS_SRC" ]]; then
        print_error "Directorio de skills de Codex no encontrado: $CODEX_SKILLS_SRC"
        print_info "Ejecuta 'python scripts/sync-codex-skills.py' primero para generar los enlaces."
        exit 1
    fi

    if [[ ! -f "$CODEX_INDEX" ]]; then
        print_warning "skills-index.json no encontrado. Algunas características pueden estar limitadas."
    fi
}

# Listar skills disponibles
list_skills() {
    print_info "Skills disponibles en $CODEX_SKILLS_SRC:"
    echo ""

    if [[ -f "$CODEX_INDEX" ]] && command -v python3 &> /dev/null; then
        # Usar Python para analizar JSON y mostrarlo ordenadamente
        python3 << 'EOF'
import json
import sys

try:
    with open('$CODEX_INDEX'.replace('$CODEX_INDEX', '''$CODEX_INDEX'''), 'r') as f:
        index = json.load(f)

    print("Categorías:")
    print("-" * 50)
    for cat, info in index.get('categories', {}).items():
        print(f"  {cat}: {info['count']} skills")

    print()
    print("Skills por categoría:")
    print("-" * 50)

    current_cat = None
    for skill in index.get('skills', []):
        if skill['category'] != current_cat:
            current_cat = skill['category']
            print(f"\n  [{current_cat}]")
        print(f"    - {skill['name']}: {skill['description'][:60]}...")

except Exception as e:
    print(f"Error al analizar el índice: {e}")
    sys.exit(1)
EOF
    else
        # Alternativa a lista simple
        for skill in "$CODEX_SKILLS_SRC"/*; do
            if [[ -L "$skill" ]] && [[ -e "$skill/SKILL.md" ]]; then
                echo "  - $(basename "$skill")"
            fi
        done
    fi

    exit 0
}

# Instalar un único skill
install_skill() {
    local skill_name="$1"
    local dry_run="$2"
    local skill_src="$CODEX_SKILLS_SRC/$skill_name"
    local skill_dest="$CODEX_SKILLS_DIR/$skill_name"

    # Comprobar si el skill existe
    if [[ ! -e "$skill_src" ]]; then
        print_error "Skill no encontrado: $skill_name"
        return 1
    fi

    # Comprobar si es un skill válido (tiene SKILL.md)
    if [[ ! -e "$skill_src/SKILL.md" ]]; then
        print_error "Skill inválido (sin SKILL.md): $skill_name"
        return 1
    fi

    if [[ "$dry_run" == "true" ]]; then
        print_info "[SIMULACIÓN] Se instalaría: $skill_name -> $skill_dest"
        return 0
    fi

    # Crear directorio de destino
    mkdir -p "$CODEX_SKILLS_DIR"

    # Eliminar instalación existente
    if [[ -e "$skill_dest" ]]; then
        print_info "Actualizando skill existente: $skill_name"
        rm -rf "$skill_dest"
    fi

    # Copiar skill (siguiendo enlaces simbólicos con -L)
    cp -rL "$skill_src" "$skill_dest"

    print_success "Instalado: $skill_name"
    return 0
}

# Instalar skills por categoría
install_category() {
    local category="$1"
    local dry_run="$2"
    local installed=0
    local failed=0

    if [[ ! -f "$CODEX_INDEX" ]]; then
        print_error "Se requiere skills-index.json para la instalación por categoría"
        exit 1
    fi

    print_info "Instalando skills de la categoría: $category"

    # Obtener skills para esta categoría desde el índice
    local skills
    skills=$(python3 -c "
import json
with open('$CODEX_INDEX', 'r') as f:
    index = json.load(f)
for skill in index.get('skills', []):
    if skill['category'] == '$category':
        print(skill['name'])
")

    if [[ -z "$skills" ]]; then
        print_error "No se encontraron skills para la categoría: $category"
        exit 1
    fi

    while IFS= read -r skill; do
        if install_skill "$skill" "$dry_run"; then
            ((installed++))
        else
            ((failed++))
        fi
    done <<< "$skills"

    echo ""
    print_info "Categoría '$category' completada: $installed instalados, $failed fallidos"
}

# Instalar todos los skills
install_all() {
    local dry_run="$1"
    local installed=0
    local failed=0

    print_info "Instalando todos los skills en: $CODEX_SKILLS_DIR"
    echo ""

    for skill in "$CODEX_SKILLS_SRC"/*; do
        if [[ -L "$skill" ]] || [[ -d "$skill" ]]; then
            local skill_name
            skill_name=$(basename "$skill")

            if install_skill "$skill_name" "$dry_run"; then
                ((installed++))
            else
                ((failed++))
            fi
        fi
    done

    echo ""
    print_info "Instalación completada: $installed instalados, $failed fallidos"

    if [[ "$dry_run" != "true" ]]; then
        echo ""
        print_success "Skills instalados en: $CODEX_SKILLS_DIR"
        print_info "Verifica con: ls $CODEX_SKILLS_DIR"
    fi
}

# Principal
main() {
    local mode="all"
    local target=""
    local dry_run="false"

    # Analizar argumentos
    while [[ $# -gt 0 ]]; do
        case $1 in
            --all)
                mode="all"
                shift
                ;;
            --category)
                mode="category"
                target="$2"
                shift 2
                ;;
            --skill)
                mode="skill"
                target="$2"
                shift 2
                ;;
            --list)
                mode="list"
                shift
                ;;
            --dry-run)
                dry_run="true"
                shift
                ;;
            --help|-h)
                show_help
                ;;
            *)
                print_error "Opción desconocida: $1"
                show_help
                ;;
        esac
    done

    # Banner
    echo ""
    echo "========================================"
    echo "  Skills de Claude - Instalador de Codex"
    echo "========================================"
    echo ""

    check_prerequisites

    case $mode in
        list)
            list_skills
            ;;
        skill)
            if [[ -z "$target" ]]; then
                print_error "Nombre de skill requerido"
                exit 1
            fi
            install_skill "$target" "$dry_run"
            ;;
        category)
            if [[ -z "$target" ]]; then
                print_error "Nombre de categoría requerido"
                exit 1
            fi
            install_category "$target" "$dry_run"
            ;;
        all)
            install_all "$dry_run"
            ;;
    esac
}

main "$@"
