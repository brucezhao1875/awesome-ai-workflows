#!/bin/bash

# Awesome AI Workflows Installation Script
# Usage: curl -sSL https://raw.githubusercontent.com/bruecezhao1875/awesome-ai-workflows/main/install.sh | bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# URLs
REPO_URL="https://github.com/bruecezhao1875/awesome-ai-workflows"
RAW_URL="https://raw.githubusercontent.com/bruecezhao1875/awesome-ai-workflows/main"
INSTALL_SCRIPT_URL="$RAW_URL/install.sh"

echo -e "${BLUE}🚀 Awesome AI Workflows Installation${NC}"
echo "=================================="

# Check if curl is available
if ! command -v curl &> /dev/null; then
    echo -e "${RED}❌ Error: curl is required but not installed.${NC}"
    exit 1
fi

# Check if git is available
if ! command -v git &> /dev/null; then
    echo -e "${YELLOW}⚠️  Warning: git is not installed. Some features may not work properly.${NC}"
fi

# Function to download file
download_file() {
    local url="$1"
    local output="$2"
    
    if command -v curl &> /dev/null; then
        curl -sSL "$url" -o "$output"
    elif command -v wget &> /dev/null; then
        wget -q -O "$output" "$url"
    else
        echo -e "${RED}❌ Error: Neither curl nor wget is available.${NC}"
        exit 1
    fi
}

# Function to ask user input
ask_user() {
    local prompt="$1"
    local default="$2"
    local response
    
    read -p "$prompt [$default]: " response
    echo "${response:-$default}"
}

# Get installation directory
INSTALL_DIR=$(ask_user "Enter installation directory" "$(pwd)")

# Create directory if it doesn't exist
if [[ ! -d "$INSTALL_DIR" ]]; then
    echo -e "${BLUE}📁 Creating directory: $INSTALL_DIR${NC}"
    mkdir -p "$INSTALL_DIR"
fi

# Change to installation directory
cd "$INSTALL_DIR"

echo -e "${BLUE}📥 Downloading Project Workflow Template...${NC}"

# Download and extract the template
if command -v git &> /dev/null; then
    # Use git clone if available
    TEMP_DIR=$(mktemp -d)
    git clone --depth 1 "$REPO_URL" "$TEMP_DIR"
    cp -r "$TEMP_DIR/.dev" ./
    rm -rf "$TEMP_DIR"
else
    # Download individual files if git is not available
    mkdir -p .dev/{config,templates/{stages},scripts,backups}
    
    # Download core files
    download_file "$RAW_URL/.dev/templates/CORE_RULES.md" ".dev/templates/CORE_RULES.md"
    download_file "$RAW_URL/.dev/config/template-config.json" ".dev/config/template-config.json"
    
    # Download stage templates
    for stage in product_analysis technical_design implementation_plan code_generation; do
        download_file "$RAW_URL/.dev/templates/stages/01_${stage}.template.md" ".dev/templates/stages/01_${stage}.template.md"
    done
    
    # Download scripts
    for script in init_project.sh set_stage.sh show_stage.sh; do
        download_file "$RAW_URL/.dev/scripts/${script}" ".dev/scripts/${script}"
        chmod +x ".dev/scripts/${script}"
    done
fi

echo -e "${GREEN}✅ Template files downloaded successfully!${NC}"

# Ask if user wants to initialize a project now
echo ""
read -p "🎯 Do you want to initialize a project now? (y/N): " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${BLUE}🚀 Initializing project...${NC}"
    
    # Run the initialization script
    if [[ -f ".dev/scripts/init_project.sh" ]]; then
        chmod +x .dev/scripts/init_project.sh
        ./.dev/scripts/init_project.sh
    else
        echo -e "${RED}❌ Error: init_project.sh not found.${NC}"
        exit 1
    fi
else
    echo -e "${YELLOW}💡 You can initialize a project later by running:${NC}"
    echo -e "${YELLOW}   cd $INSTALL_DIR${NC}"
    echo -e "${YELLOW}   ./.dev/scripts/init_project.sh${NC}"
fi

# Show success message
echo ""
echo -e "${GREEN}🎉 Installation completed successfully!${NC}"
echo "=================================="
echo -e "${BLUE}📁 Installation directory: $INSTALL_DIR${NC}"
echo -e "${BLUE}📋 Usage:${NC}"
echo "  cd $INSTALL_DIR"
echo "  ./.dev/scripts/show_stage.sh    # View available stages"
echo "  ./.dev/scripts/set_stage.sh 1   # Start with product analysis"
echo ""
echo -e "${BLUE}📚 Documentation:${NC}"
echo "  Local: $INSTALL_DIR/README.md"
echo "  Online: $REPO_URL"
echo ""
echo -e "${BLUE}🤝 Need help?${NC}"
echo "  Report issues: $REPO_URL/issues"
echo "  Discussions: $REPO_URL/discussions"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"