# Design Workflow Scaffold

A reusable template for setting up the **Trinity Design Workflow** (design-md + impeccable + Matt Pocock skills) in new projects.

## What's Included

This template provides a complete design system workflow that can be copied into any new frontend project:

| File | Purpose |
|------|---------|
| `.impeccable/config.json` | Design audit configuration |
| `DESIGN.md.template` | Design system tokens and guidelines |
| `PRODUCT.md.template` | Product design context |
| `CONTEXT.md.template` | Domain glossary and terminology |
| `scripts/init-design-workflow.sh` | One-click initialization script |

## The Trinity Workflow

```
teach → shape → craft → audit → polish
  ↑_________________________________↓
```

1. **design.md** defines the design specification (colors, typography, spacing, components)
2. **impeccable** enforces design consistency by detecting visual anti-patterns
3. **Matt Pocock skills** provide behavioral guardrails for AI-assisted development

## Quick Start

### Option 1: Use the Init Script (Recommended)

```bash
# From your new project's frontend directory
cd my-project/frontend

# Run the initialization script
bash /path/to/.template/design-workflow/scripts/init-design-workflow.sh \
  "My Project Name" \
  "#647269"
```

This will:
1. Check Node.js >= 18
2. Install `@google/design.md` and `impeccable`
3. Copy `.impeccable/config.json`
4. Generate `DESIGN.md`, `PRODUCT.md`, and `CONTEXT.md`
5. Add npm scripts to `package.json`
6. Run first design.md lint
7. Run first impeccable detect
8. Install Matt Pocock skills

### Option 2: Manual Setup

If you prefer manual control, copy files individually:

```bash
# 1. Copy design audit config
mkdir -p .impeccable
cp .template/design-workflow/.impeccable/config.json .impeccable/

# 2. Copy templates and replace placeholders
cp .template/design-workflow/DESIGN.md.template DESIGN.md
cp .template/design-workflow/PRODUCT.md.template PRODUCT.md
cp .template/design-workflow/CONTEXT.md.template CONTEXT.md

# 3. Install dependencies
npm install -D @google/design.md impeccable

# 4. Add npm scripts (see below)
```

### Option 3: Customize Before Init

Edit the template files first, then run the init script:

```bash
# Edit templates to match your brand
vim .template/design-workflow/DESIGN.md.template
vim .template/design-workflow/PRODUCT.md.template

# Then run init
bash scripts/init-design-workflow.sh "My Project"
```

## Placeholder Reference

Templates use `{{PLACEHOLDER}}` syntax for customization:

### DESIGN.md.template

| Placeholder | Default | Description |
|-------------|---------|-------------|
| `{{PROJECT_NAME}}` | New Project | Your project name |
| `{{PRIMARY_COLOR_NAME}}` | Slate Green | Name of your primary color |
| `{{PRIMARY_HUE}}` | 145 | OKLCH hue value (0-360) |
| `{{PRIMARY_500}}` | #647269 | Primary color hex |
| `{{DISPLAY_FONT}}` | Noto Serif SC | Heading font family |
| `{{BODY_FONT}}` | Inter | Body text font family |

### PRODUCT.md.template

| Placeholder | Default | Description |
|-------------|---------|-------------|
| `{{PROJECT_NAME}}` | New Project | Product name |
| `{{TARGET_USERS}}` | target users | Primary user group |
| `{{CORE_VALUE}}` | core value | Value proposition |
| `{{PRIMARY_USER_ROLE}}` | Primary User | Main user persona |
| `{{DOMAIN}}` | Domain | Business domain |

### CONTEXT.md.template

| Placeholder | Default | Description |
|-------------|---------|-------------|
| `{{PROJECT_NAME}}` | New Project | Project name |
| `{{PROJECT_TYPE}}` | web application | Type of project |
| `{{TERM_1}}` | Core Entity | Domain term |
| `{{TECH_TERM_1}}` | Framework | Technical term |

## npm Scripts

After initialization, these scripts are available:

```bash
# Lint DESIGN.md syntax and token consistency
npm run design:teach

# Generate design spec summary
npm run design:shape

# Export Tailwind CSS variables from DESIGN.md
npm run design:craft

# Detect visual anti-patterns in source code
npm run design:audit

# Check installed design skills
npm run design:polish

# Install recommended design skills
npm run design:fix

# Run all checks in sequence
npm run design:all
```

## Matt Pocock Skills

The initialization script installs 6 behavioral guardrails:

| Skill | When to Use | Purpose |
|-------|-------------|---------|
| `mattpocock-tdd` | Before writing features | Enforce test-first development |
| `mattpocock-grill-me` | Before committing | Self-review code quality |
| `mattpocock-diagnose` | When debugging | Root cause analysis |
| `mattpocock-architecture` | Adding modules | Prevent wrong abstractions |
| `mattpocock-grill-with-docs` | API reviews | Verify implementation matches docs |
| `mattpocock-zoom-out` | PR reviews | Maintain big-picture thinking |

## Customization Guide

### Changing the Primary Color

Edit `DESIGN.md` after generation:

```yaml
colors:
  primary:
    500: { oklch: "55% 0.05 200", hex: "#5a6b7c" }  # Change hue to 200 (blue)
```

Then regenerate Tailwind variables:

```bash
npm run design:craft
```

### Adding Custom Rules to Impeccable

Edit `.impeccable/config.json`:

```json
{
  "lineLengthMax": 120,
  "spotlightBlur": true,
  "disabledRules": ["overused-radius"]
}
```

### Adding Domain Terms

Edit `CONTEXT.md` to add your business terminology:

```markdown
### Order
- **Definition**: A customer purchase request
- **Used in**: OrderService, CheckoutView
- **Related**: Cart, Payment, Shipping
```

## Workflow Example

Starting a new feature with the Trinity Workflow:

```bash
# Step 1: Check design spec
npm run design:shape

# Step 2: Call mattpocock-tdd skill (in your AI assistant)
# Write tests first

# Step 3: Implement with DESIGN.md tokens
# Use --color-primary-500, --shadow-warm, etc.

# Step 4: Run design audit
npm run design:audit

# Step 5: Call mattpocock-grill-me skill
# Self-review before commit

# Step 6: Commit
git add . && git commit -m "feat: add new feature"
```

## Troubleshooting

### Node.js Version Error

```bash
# Check version
node -v  # Must be >= 18

# Update if needed (using nvm)
nvm install 18
nvm use 18
```

### design.md Export Fails

```bash
# Ensure DESIGN.md syntax is valid
npm run design:teach

# Check for YAML syntax errors
npx design.md lint DESIGN.md
```

### Impeccable Detect Finds No Files

```bash
# Ensure you have a src/ directory
mkdir -p src

# Or specify a different directory
npx impeccable detect app/
```

## Requirements

- Node.js >= 18
- npm >= 9
- Mac or Linux (Windows: use WSL)

## License

MIT

---

*This scaffold is part of the teaching-plan-system project design workflow.*
