#!/bin/bash

# VoiceScribe Stage Information Script
# Shows current active stage and available stages

set -e

DEV_DIR="$(dirname "$0")/.."
TEMPLATES_DIR="$DEV_DIR/templates/stages"
TARGET_FILE="$DEV_DIR/CLAUDE.md"
STAGE_TRACKER="$DEV_DIR/.current_stage"

echo "🎯 VoiceScribe Stage Management System"
echo "=================================="

# Show current stage
if [[ -f "$STAGE_TRACKER" ]]; then
    CURRENT_STAGE=$(cat "$STAGE_TRACKER")
    echo "📍 Current Stage: $CURRENT_STAGE"
else
    echo "📍 Current Stage: Not set (use ../scripts/set_stage.sh to activate a stage)"
fi

# Show CLAUDE.md status
if [[ -f "$TARGET_FILE" ]]; then
    echo "📄 Active Prompt: $TARGET_FILE (exists)"
else
    echo "📄 Active Prompt: $TARGET_FILE (not found)"
fi

echo ""
echo "📋 Available Stages:"
echo "==================="

# List all available stages
if [[ -d "$TEMPLATES_DIR" ]]; then
    for stage_file in "$TEMPLATES_DIR"/0*.md; do
        if [[ -f "$stage_file" ]]; then
            stage_num=$(basename "$stage_file" | cut -d'_' -f1 | sed 's/^0//')
            stage_name=$(basename "$stage_file" .md | cut -d'_' -f2-)
            
            # Mark current stage
            marker="  "
            if [[ -f "$STAGE_TRACKER" ]] && [[ "$(cat "$STAGE_TRACKER")" == "$stage_num" ]]; then
                marker="> "
            fi
            
            echo "${marker}Stage $stage_num: $stage_name"
            
            # Show description
            case $stage_num in
                1) echo "${marker}   └─> Product analysis and requirements gathering" ;;
                2) echo "${marker}   └─> Technical architecture and design decisions" ;;
                3) echo "${marker}   └─> Implementation planning and task breakdown" ;;
                4) echo "${marker}   └─> Code generation and development execution" ;;
            esac
        fi
    done
else
    echo "❌ Error: Templates directory not found: $TEMPLATES_DIR"
fi

echo ""
echo "🛠️  Usage Commands:"
echo "=================="
echo "../scripts/set_stage.sh 1    # Switch to Stage 1 (Product Analysis)"
echo "../scripts/set_stage.sh 2    # Switch to Stage 2 (Technical Design)"
echo "../scripts/set_stage.sh 3    # Switch to Stage 3 (Implementation Plan)"
echo "../scripts/set_stage.sh 4    # Switch to Stage 4 (Code Generation)"
echo ""
echo "💡 Tips:"
echo "- Each stage switch creates a backup of the current CLAUDE.md"
echo "- Use this command anytime to check which stage is active"
echo "- The CORE_RULES.md file provides consistent guidelines across all stages"