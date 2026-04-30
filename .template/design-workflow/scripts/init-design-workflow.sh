#!/bin/bash
#
# Design Workflow Initialization Script
# One-click setup for the design-md + impeccable + Matt Pocock skills workflow
#
# Usage:
#   cd your-project/frontend
#   bash /path/to/init-design-workflow.sh [project-name] [primary-color-hex]
#
# Requirements:
#   - Node.js >= 18
#   - npm (comes with Node.js)
#   - Mac or Linux
#

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$(dirname "$SCRIPT_DIR")"

# Default values
PROJECT_NAME="${1:-New Project}"
PRIMARY_COLOR="${2:-#647269}"
PRIMARY_COLOR_NAME="Slate Green"
DISPLAY_FONT="Noto Serif SC"
BODY_FONT="Inter"
PRIMARY_LANGUAGE="中文"
LINE_LENGTH_MAX="100"

print_header() {
    echo ""
    echo "========================================"
    echo "  Design Workflow Setup"
    echo "  Project: $PROJECT_NAME"
    echo "========================================"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# 1. Check Node.js version
check_node() {
    print_info "Checking Node.js version..."

    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js >= 18 first."
        exit 1
    fi

    NODE_VERSION=$(node -v | sed 's/v//')
    MAJOR_VERSION=$(echo "$NODE_VERSION" | cut -d. -f1)

    if [ "$MAJOR_VERSION" -lt 18 ]; then
        print_error "Node.js version $NODE_VERSION is too old. Requires >= 18."
        exit 1
    fi

    print_success "Node.js $NODE_VERSION found"
}

# 2. Check npm
check_npm() {
    print_info "Checking npm..."

    if ! command -v npm &> /dev/null; then
        print_error "npm is not installed. Please install npm."
        exit 1
    fi

    NPM_VERSION=$(npm -v)
    print_success "npm $NPM_VERSION found"
}

# 3. Install dependencies
install_deps() {
    print_info "Installing design.md and impeccable..."

    # Check if we're in a frontend directory or need to create one
    if [ ! -f "package.json" ]; then
        print_warning "No package.json found in current directory."
        read -p "Create a frontend/ directory? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            mkdir -p frontend
            cd frontend
            npm init -y
        else
            print_error "Please run this script from your frontend directory."
            exit 1
        fi
    fi

    # Install dependencies
    npm install -D @google/design.md impeccable

    print_success "Dependencies installed"
}

# 4. Copy .impeccable config
copy_impeccable_config() {
    print_info "Copying impeccable configuration..."

    mkdir -p .impeccable
    cp "$TEMPLATE_DIR/.impeccable/config.json" .impeccable/config.json

    # Replace placeholders in config
    sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" .impeccable/config.json
    sed -i.bak "s/{{LINE_LENGTH_MAX|100}}/$LINE_LENGTH_MAX/g" .impeccable/config.json
    rm -f .impeccable/config.json.bak

    print_success ".impeccable/config.json created"
}

# 5. Generate DESIGN.md
generate_design_md() {
    print_info "Generating DESIGN.md..."

    cp "$TEMPLATE_DIR/DESIGN.md.template" DESIGN.md

    # Replace placeholders
    sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_COLOR_NAME}}/$PRIMARY_COLOR_NAME/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_HUE}}/145/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_50}}/#f4f7f5/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_100}}/#e9eeeb/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_200}}/#d1ddd5/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_300}}/#b7c6bc/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_400}}/#85998c/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_500}}/#647269/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_600}}/#435549/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_700}}/#36453b/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_800}}/#2f3c34/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_900}}/#1f3128/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_50_RGB}}/244 247 245/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_100_RGB}}/233 238 235/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_200_RGB}}/209 221 213/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_300_RGB}}/183 198 188/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_400_RGB}}/133 153 140/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_500_RGB}}/100 114 105/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_600_RGB}}/67 85 73/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_700_RGB}}/54 69 59/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_800_RGB}}/47 60 52/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_900_RGB}}/31 49 40/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_RGB_SHADOW}}/67 85 73/g" DESIGN.md
    sed -i.bak "s/{{PRIMARY_RGB_BADGE}}/67 85 73/g" DESIGN.md
    sed -i.bak "s/{{DISPLAY_FONT}}/$DISPLAY_FONT/g" DESIGN.md
    sed -i.bak "s/{{BODY_FONT}}/$BODY_FONT/g" DESIGN.md
    sed -i.bak "s/{{COLOR_RATIONALE}}/its natural, professional appearance suitable for the domain/g" DESIGN.md

    rm -f DESIGN.md.bak

    print_success "DESIGN.md generated"
}

# 6. Generate PRODUCT.md
generate_product_md() {
    print_info "Generating PRODUCT.md..."

    cp "$TEMPLATE_DIR/PRODUCT.md.template" PRODUCT.md

    sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" PRODUCT.md
    sed -i.bak "s/{{TARGET_USERS}}/target users/g" PRODUCT.md
    sed -i.bak "s/{{CORE_VALUE}}/core value proposition/g" PRODUCT.md
    sed -i.bak "s/{{PRODUCT_FORM}}/Web application/g" PRODUCT.md
    sed -i.bak "s/{{TEAM_NAME}}/Development Team/g" PRODUCT.md
    sed -i.bak "s/{{PRIMARY_USER_ROLE}}/Primary User/g" PRODUCT.md
    sed -i.bak "s/{{USER_AGE_RANGE}}/25-50/g" PRODUCT.md
    sed -i.bak "s/{{USER_TECH_SKILL}}/Medium - familiar with basic software/g" PRODUCT.md
    sed -i.bak "s/{{SCENARIO_1}}/Daily workflow scenario 1/g" PRODUCT.md
    sed -i.bak "s/{{SCENARIO_2}}/Daily workflow scenario 2/g" PRODUCT.md
    sed -i.bak "s/{{SCENARIO_3}}/Daily workflow scenario 3/g" PRODUCT.md
    sed -i.bak "s/{{PAIN_POINT_1}}/Current pain point 1/g" PRODUCT.md
    sed -i.bak "s/{{PAIN_POINT_2}}/Current pain point 2/g" PRODUCT.md
    sed -i.bak "s/{{PAIN_POINT_3}}/Current pain point 3/g" PRODUCT.md
    sed -i.bak "s/{{EXPECTATION_1}}/User expectation 1/g" PRODUCT.md
    sed -i.bak "s/{{EXPECTATION_2}}/User expectation 2/g" PRODUCT.md
    sed -i.bak "s/{{EXPECTATION_3}}/User expectation 3/g" PRODUCT.md
    sed -i.bak "s/{{SECONDARY_USER_ROLE}}/Secondary User/g" PRODUCT.md
    sed -i.bak "s/{{SECONDARY_ROLE_DESCRIPTION}}/Secondary user description/g" PRODUCT.md
    sed -i.bak "s/{{SECONDARY_NEED_1}}/Secondary need 1/g" PRODUCT.md
    sed -i.bak "s/{{SECONDARY_NEED_2}}/Secondary need 2/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_1}}/Professional/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_1_EN}}/Professional/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_1_DESC}}/Professional and reliable/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_2}}/Warm/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_2_EN}}/Warm/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_2_DESC}}/Friendly and approachable/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_3}}/Clean/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_3_EN}}/Clean/g" PRODUCT.md
    sed -i.bak "s/{{KEYWORD_3_DESC}}/Clear and minimal/g" PRODUCT.md
    sed -i.bak "s/{{BRAND_PERSONALITY_DESCRIPTION}}/The brand personality goes here. Describe how the product should feel to users./g" PRODUCT.md
    sed -i.bak "s/{{PRIMARY_LANGUAGE}}/$PRIMARY_LANGUAGE/g" PRODUCT.md
    sed -i.bak "s/{{DOMAIN}}/Domain/g" PRODUCT.md
    sed -i.bak "s/{{DOMAIN_PRINCIPLE_1}}/Domain-specific principle 1/g" PRODUCT.md
    sed -i.bak "s/{{DOMAIN_PRINCIPLE_2}}/Domain-specific principle 2/g" PRODUCT.md
    sed -i.bak "s/{{DOMAIN_PRINCIPLE_3}}/Domain-specific principle 3/g" PRODUCT.md
    sed -i.bak "s/{{PRIMARY_COLOR_NAME}}/$PRIMARY_COLOR_NAME/g" PRODUCT.md
    sed -i.bak "s/{{FRONTEND_FRAMEWORK}}/Vue 3 + TypeScript/g" PRODUCT.md
    sed -i.bak "s/{{STYLING_SOLUTION}}/Tailwind CSS/g" PRODUCT.md
    sed -i.bak "s/{{BUILD_TOOL}}/Vite/g" PRODUCT.md
    sed -i.bak "s/{{STATE_MANAGEMENT}}/Pinia/g" PRODUCT.md
    sed -i.bak "s/{{FIRST_LOAD_TARGET}}/2 seconds/g" PRODUCT.md
    sed -i.bak "s/{{EDITOR_RESPONSE_TARGET}}/100ms/g" PRODUCT.md
    sed -i.bak "s/{{API_RESPONSE_TARGET}}/300ms/g" PRODUCT.md
    sed -i.bak "s/{{COMPETITOR_1}}/Competitor A/g" PRODUCT.md
    sed -i.bak "s/{{COMPETITOR_1_WEAKNESS}}/Weakness description/g" PRODUCT.md
    sed -i.bak "s/{{COMPETITOR_2}}/Competitor B/g" PRODUCT.md
    sed -i.bak "s/{{COMPETITOR_2_WEAKNESS}}/Weakness description/g" PRODUCT.md
    sed -i.bak "s/{{REFERENCE_1}}/Reference 1/g" PRODUCT.md
    sed -i.bak "s/{{REFERENCE_1_STRENGTH}}/Strength description/g" PRODUCT.md
    sed -i.bak "s/{{REFERENCE_2}}/Reference 2/g" PRODUCT.md
    sed -i.bak "s/{{REFERENCE_2_STRENGTH}}/Strength description/g" PRODUCT.md
    sed -i.bak "s/{{DIFFERENTIATOR_1}}/Key differentiator 1/g" PRODUCT.md
    sed -i.bak "s/{{DIFFERENTIATOR_2}}/Key differentiator 2/g" PRODUCT.md
    sed -i.bak "s/{{METRIC_1}}/User satisfaction/g" PRODUCT.md
    sed -i.bak "s/{{TARGET_1}}/> 4.0\/5.0/g" PRODUCT.md
    sed -i.bak "s/{{MEASURE_1}}/Survey/g" PRODUCT.md
    sed -i.bak "s/{{METRIC_2}}/Task completion time/g" PRODUCT.md
    sed -i.bak "s/{{TARGET_2}}/< 5 minutes/g" PRODUCT.md
    sed -i.bak "s/{{MEASURE_2}}/Analytics/g" PRODUCT.md
    sed -i.bak "s/{{METRIC_3}}/System uptime/g" PRODUCT.md
    sed -i.bak "s/{{TARGET_3}}/> 99.5%/g" PRODUCT.md
    sed -i.bak "s/{{MEASURE_3}}/Monitoring/g" PRODUCT.md
    sed -i.bak "s/{{VERSION_DATE}}/$(date +%Y-%m-%d)/g" PRODUCT.md

    rm -f PRODUCT.md.bak

    print_success "PRODUCT.md generated"
}

# 7. Generate CONTEXT.md
generate_context_md() {
    print_info "Generating CONTEXT.md..."

    cp "$TEMPLATE_DIR/CONTEXT.md.template" CONTEXT.md

    sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" CONTEXT.md
    sed -i.bak "s/{{PROJECT_TYPE}}/web application/g" CONTEXT.md
    sed -i.bak "s/{{TARGET_USERS}}/target users/g" CONTEXT.md
    sed -i.bak "s/{{FRONTEND_STACK}}/Vue 3 + TypeScript/g" CONTEXT.md
    sed -i.bak "s/{{BACKEND_STACK}}/backend technology/g" CONTEXT.md
    sed -i.bak "s/{{TERM_1}}/Core Entity/g" CONTEXT.md
    sed -i.bak "s/{{TERM_1_DEFINITION}}/The main entity of the system/g" CONTEXT.md
    sed -i.bak "s/{{TERM_1_USAGE}}/Used throughout the application/g" CONTEXT.md
    sed -i.bak "s/{{TERM_1_RELATED}}/Related terms/g" CONTEXT.md
    sed -i.bak "s/{{TERM_2}}/Secondary Entity/g" CONTEXT.md
    sed -i.bak "s/{{TERM_2_DEFINITION}}/A supporting entity in the system/g" CONTEXT.md
    sed -i.bak "s/{{TERM_2_USAGE}}/Used in specific modules/g" CONTEXT.md
    sed -i.bak "s/{{TERM_2_RELATED}}/Related terms/g" CONTEXT.md
    sed -i.bak "s/{{TERM_3}}/Workflow/g" CONTEXT.md
    sed -i.bak "s/{{TERM_3_DEFINITION}}/A user workflow or process/g" CONTEXT.md
    sed -i.bak "s/{{TERM_3_USAGE}}/Used in workflow definitions/g" CONTEXT.md
    sed -i.bak "s/{{TERM_3_RELATED}}/Related terms/g" CONTEXT.md
    sed -i.bak "s/{{TERM_4}}/Feature/g" CONTEXT.md
    sed -i.bak "s/{{TERM_4_DEFINITION}}/A specific feature or capability/g" CONTEXT.md
    sed -i.bak "s/{{TERM_4_USAGE}}/Used in feature documentation/g" CONTEXT.md
    sed -i.bak "s/{{TERM_4_RELATED}}/Related terms/g" CONTEXT.md
    sed -i.bak "s/{{TERM_5}}/Integration/g" CONTEXT.md
    sed -i.bak "s/{{TERM_5_DEFINITION}}/An external integration point/g" CONTEXT.md
    sed -i.bak "s/{{TERM_5_USAGE}}/Used in integration specs/g" CONTEXT.md
    sed -i.bak "s/{{TERM_5_RELATED}}/Related terms/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_1}}/Framework/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_1_DEFINITION}}/The main frontend framework/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_1_USAGE}}/Used in all components/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_1_RELATED}}/Related technologies/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_2}}/State Management/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_2_DEFINITION}}/How application state is managed/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_2_USAGE}}/Used in stores and composables/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_2_RELATED}}/Related technologies/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_3}}/Styling/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_3_DEFINITION}}/The CSS/styling approach/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_3_USAGE}}/Used in all components/g" CONTEXT.md
    sed -i.bak "s/{{TECH_TERM_3_RELATED}}/Related technologies/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_1}}/API/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_1_FULL}}/Application Programming Interface/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_1_CONTEXT}}/Backend communication/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_2}}/UI/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_2_FULL}}/User Interface/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_2_CONTEXT}}/Frontend components/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_3}}/UX/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_3_FULL}}/User Experience/g" CONTEXT.md
    sed -i.bak "s/{{ABBREV_3_CONTEXT}}/Design and interaction/g" CONTEXT.md

    rm -f CONTEXT.md.bak

    print_success "CONTEXT.md generated"
}

# 8. Add npm scripts
add_npm_scripts() {
    print_info "Adding npm scripts to package.json..."

    # Use node to safely modify package.json
    node -e "
        const fs = require('fs');
        const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
        pkg.scripts = pkg.scripts || {};
        pkg.scripts['design:teach'] = 'npx design.md lint DESIGN.md';
        pkg.scripts['design:shape'] = 'npx design.md spec';
        pkg.scripts['design:craft'] = 'npx design.md export --format tailwind DESIGN.md';
        pkg.scripts['design:audit'] = 'npx impeccable detect src/';
        pkg.scripts['design:polish'] = 'npx impeccable skills check';
        pkg.scripts['design:fix'] = 'npx impeccable skills install';
        pkg.scripts['design:all'] = 'npm run design:teach \u0026\u0026 npm run design:audit \u0026\u0026 npm run design:polish';
        fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2) + '\\n');
        console.log('Scripts added successfully');
    "

    print_success "npm scripts added"
}

# 9. Run first design.md lint
run_design_lint() {
    print_info "Running first design.md lint..."

    if npx design.md lint DESIGN.md; then
        print_success "design.md lint passed"
    else
        print_warning "design.md lint found issues. Check DESIGN.md for details."
    fi
}

# 10. Run first impeccable detect
run_impeccable_detect() {
    print_info "Running first impeccable detect..."

    if [ -d "src" ]; then
        if npx impeccable detect src/; then
            print_success "impeccable detect passed"
        else
            print_warning "impeccable detect found issues. Check output for details."
        fi
    else
        print_warning "No src/ directory found. Skipping impeccable detect."
        print_info "Run 'npx impeccable detect src/' after creating your source files."
    fi
}

# 11. Install Matt Pocock skills
install_mattpocock_skills() {
    print_info "Installing Matt Pocock skills..."

    SKILLS_DIR="$HOME/.claude/skills"
    mkdir -p "$SKILLS_DIR"

    if [ -d "/tmp/mattpocock-skills" ]; then
        rm -rf /tmp/mattpocock-skills
    fi

    if git clone --depth 1 https://github.com/mattpocock/skills.git /tmp/mattpocock-skills 2>/dev/null; then
        cp -r /tmp/mattpocock-skills/skills/* "$SKILLS_DIR/"
        print_success "Matt Pocock skills installed to ~/.claude/skills/"
    else
        print_warning "Could not install Matt Pocock skills automatically."
        print_info "You can install them manually:"
        echo "  git clone https://github.com/mattpocock/skills.git /tmp/mattpocock-skills"
        echo "  cp -r /tmp/mattpocock-skills/skills/* ~/.claude/skills/"
    fi
}

# Print next steps
print_next_steps() {
    echo ""
    echo "========================================"
    echo -e "${GREEN}  Setup Complete!${NC}"
    echo "========================================"
    echo ""
    echo "Next steps:"
    echo ""
    echo "1. Customize the generated files:"
    echo "   - DESIGN.md: Update colors, fonts, and tokens"
    echo "   - PRODUCT.md: Fill in product details and user personas"
    echo "   - CONTEXT.md: Add your domain-specific terminology"
    echo ""
    echo "2. Available npm scripts:"
    echo "   npm run design:teach   - Lint DESIGN.md"
    echo "   npm run design:shape   - Generate design spec"
    echo "   npm run design:craft   - Export Tailwind CSS variables"
    echo "   npm run design:audit   - Run impeccable detect"
    echo "   npm run design:all     - Run all checks"
    echo ""
    echo "3. Install ECC skills for your tech stack:"
    echo "   - Vue 3: frontend-patterns, frontend-design"
    echo "   - React: frontend-patterns, remotion-video-creation"
    echo "   - Full-stack: docker-patterns, backend-patterns, api-design"
    echo ""
    echo "4. Start developing with the workflow:"
    echo "   - Before any UI work: npm run design:shape"
    echo "   - After implementation: npm run design:audit"
    echo "   - Before commit: Call mattpocock-grill-me skill"
    echo ""
    echo "For more information, see:"
    echo "  https://github.com/mattpocock/skills"
    echo ""
}

# Main execution
main() {
    print_header

    check_node
    check_npm
    install_deps
    copy_impeccable_config
    generate_design_md
    generate_product_md
    generate_context_md
    add_npm_scripts
    run_design_lint
    run_impeccable_detect
    install_mattpocock_skills

    print_next_steps
}

main "$@"
