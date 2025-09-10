#!/bin/bash

# Project Workflow Initialization Script
# Usage: ./init_project.sh

set -e

DEV_DIR="$(dirname "$0")/.."
CONFIG_DIR="$DEV_DIR/config"
TEMPLATES_DIR="$DEV_DIR/templates/stages"
PROJECT_CONFIG="$CONFIG_DIR/project-config.json"
TEMPLATE_CONFIG="$CONFIG_DIR/template-config.json"

echo "🚀 Project Workflow Initialization"
echo "=================================="

# Check if project already initialized
if [[ -f "$PROJECT_CONFIG" ]]; then
    echo "⚠️  Project already initialized!"
    echo "Current configuration:"
    cat "$PROJECT_CONFIG" | jq . 2>/dev/null || cat "$PROJECT_CONFIG"
    echo ""
    read -p "Do you want to reinitialize? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 0
    fi
fi

# Get project information from user
echo "📝 Please enter project information:"
echo "=================================="

read -p "Project Name: " PROJECT_NAME
read -p "Reference Product: " REFERENCE_PRODUCT
read -p "Product Description: " PRODUCT_DESCRIPTION
read -p "Product Type (web/app/api/tool): " PRODUCT_TYPE
read -p "Target Users: " TARGET_USERS
read -p "Project Goal: " PROJECT_GOAL
read -p "Tech Stack Preference: " TECH_STACK

# Create project configuration
cat > "$PROJECT_CONFIG" << EOF
{
  "project_name": "$PROJECT_NAME",
  "reference_product": "$REFERENCE_PRODUCT",
  "product_description": "$PRODUCT_DESCRIPTION",
  "product_type": "$PRODUCT_TYPE",
  "target_users": "$TARGET_USERS",
  "project_goal": "$PROJECT_GOAL",
  "tech_stack": "$TECH_STACK",
  "created_date": "$(date +%Y-%m-%d)",
  "initialized": true
}
EOF

echo "✅ Project configuration created!"

# Generate stage files from templates
echo "📋 Generating stage files..."

for template_file in "$TEMPLATES_DIR"/*.template.md; do
    if [[ -f "$template_file" ]]; then
        stage_file=$(basename "$template_file" .template.md)
        output_file="$TEMPLATES_DIR/$stage_file.md"
        
        echo "  📝 Creating $stage_file.md..."
        
        # Replace placeholders with actual values
        sed -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
            -e "s/{{REFERENCE_PRODUCT}}/$REFERENCE_PRODUCT/g" \
            -e "s/{{PRODUCT_DESCRIPTION}}/$PRODUCT_DESCRIPTION/g" \
            -e "s/{{PRODUCT_TYPE}}/$PRODUCT_TYPE/g" \
            -e "s/{{TARGET_USERS}}/$TARGET_USERS/g" \
            -e "s/{{PROJECT_GOAL}}/$PROJECT_GOAL/g" \
            -e "s/{{TECH_STACK}}/$TECH_STACK/g" \
            "$template_file" > "$output_file"
    fi
done

echo "✅ Stage files generated!"

# Set initial stage to 1 (Product Analysis)
echo "$1" > "$DEV_DIR/.current_stage" 2>/dev/null || echo "1" > "$DEV_DIR/.current_stage"

echo ""
echo "🎉 Project initialization completed!"
echo "=================================="
echo "📄 Project Configuration: $PROJECT_CONFIG"
echo "🎯 Current Stage: $(cat "$DEV_DIR/.current_stage")"
echo ""
echo "🛠️  Next Steps:"
echo "  ./show_stage.sh    # View available stages"
echo "  ./set_stage.sh 1   # Start with Product Analysis"
echo ""
echo "💡 Tip: You can modify $PROJECT_CONFIG anytime to update project settings"