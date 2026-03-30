#!/bin/bash
# Yacare Deck — Installer
# Instala la skill de presentaciones para Claude Code

set -e

SKILL_DIR="$HOME/.claude/skills/deck"

echo ""
echo "  Yacare Deck — Instalador"
echo "  ========================"
echo ""

# Crear directorio
mkdir -p "$SKILL_DIR"

# Detectar directorio del script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Copiar archivos
cp "$SCRIPT_DIR/skill/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$SCRIPT_DIR/skill/template.html" "$SKILL_DIR/template.html"
cp "$SCRIPT_DIR/skill/logo_yacare.svg" "$SKILL_DIR/logo_yacare.svg"

echo "  Archivos instalados en: $SKILL_DIR"
echo ""
echo "  Listo. Abri Claude Code y escribi:"
echo ""
echo "    /deck Propuesta de X para Y"
echo ""
echo "  El deck se genera en ./public/decks/ del proyecto donde estes."
echo ""
