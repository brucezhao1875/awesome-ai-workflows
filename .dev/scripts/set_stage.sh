#!/bin/bash

# VoiceScribe Stage Management Script
# Usage: ./set_stage.sh <stage_number>
# Example: ./set_stage.sh 2

set -e

STAGE_NUM=$1
DEV_DIR="$(dirname "$0")/.."
PROJECT_DIR="$(dirname "$DEV_DIR")"
TEMPLATES_DIR="$DEV_DIR/templates/stages"
TARGET_FILE="$DEV_DIR/CLAUDE.md"
PROJECT_ROOT_FILE="$PROJECT_DIR/CLAUDE.md"
CORE_RULES="$DEV_DIR/templates/CORE_RULES.md"
STAGE_TRACKER="$DEV_DIR/.current_stage"
BACKUPS_DIR="$DEV_DIR/backups"

# Validate stage number
if [[ -z "$STAGE_NUM" ]]; then
    echo "❌ Error: Stage number required"
    echo "Usage: $0 <stage_number>"
    echo "Available stages: 1, 2, 3, 4"
    exit 1
fi

if [[ ! "$STAGE_NUM" =~ ^[1-4]$ ]]; then
    echo "❌ Error: Invalid stage number. Must be 1, 2, 3, or 4"
    exit 1
fi

# Check if templates directory exists
if [[ ! -d "$TEMPLATES_DIR" ]]; then
    echo "❌ Error: Templates directory not found: $TEMPLATES_DIR"
    exit 1
fi

# Check if target prompt file exists
STAGE_PROMPT="$TEMPLATES_DIR/0${STAGE_NUM}_"
case $STAGE_NUM in
    1) STAGE_PROMPT+="product_analysis.md" ;;
    2) STAGE_PROMPT+="technical_design.md" ;;
    3) STAGE_PROMPT+="implementation_plan.md" ;;
    4) STAGE_PROMPT+="code_generation.md" ;;
esac

if [[ ! -f "$STAGE_PROMPT" ]]; then
    echo "❌ Error: Stage prompt file not found: $STAGE_PROMPT"
    exit 1
fi

# Check if CORE_RULES.md exists
if [[ ! -f "$CORE_RULES" ]]; then
    echo "❌ Error: Core rules file not found: $CORE_RULES"
    echo "Please create $CORE_RULES first with your core work rules"
    exit 1
fi

echo "🔄 Switching to Stage $STAGE_NUM..."

# Create backup of current CLAUDE.md if it exists
if [[ -f "$TARGET_FILE" ]]; then
    mkdir -p "$BACKUPS_DIR"
    BACKUP_FILE="$BACKUPS_DIR/CLAUDE.md.backup.$(date +%Y%m%d_%H%M%S)"
    cp "$TARGET_FILE" "$BACKUP_FILE"
    echo "📋 Backup created: $BACKUP_FILE"
fi

# Copy stage prompt to CLAUDE.md
cp "$STAGE_PROMPT" "$TARGET_FILE"

# Also copy to project root for Claude to read
cp "$TARGET_FILE" "$PROJECT_ROOT_FILE"

# Update stage tracker
echo "$STAGE_NUM" > "$STAGE_TRACKER"

# Show success message
echo "✅ Successfully switched to Stage $STAGE_NUM"
echo "📄 Active prompt: $(basename "$STAGE_PROMPT")"
echo "🎯 Current stage: $STAGE_NUM"
echo "📁 Project root CLAUDE.md updated for Claude"

# Show stage description
case $STAGE_NUM in
    1) echo "📝 Stage 1: Product Analysis - Understanding requirements and defining scope" ;;
    2) echo "🎨 Stage 2: Technical Design - Architecture and technology decisions" ;;
    3) echo "📋 Stage 3: Implementation Plan - Task breakdown and project planning" ;;
    4) echo "💻 Stage 4: Code Generation - Actual implementation and development" ;;
esac

echo ""
echo "💡 Tip: Use '../scripts/show_stage.sh' to see current stage and available stages"