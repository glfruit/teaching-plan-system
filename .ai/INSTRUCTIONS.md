# AI Development Workflow Guide

> **Version**: v4.2  
> **Updated**: 2026-05-01  
> **Scope**: Four-layer skill architecture — GSD × Superpowers × Matt Pocock × ECC

---

## Four-Layer Architecture

This project uses a **four-layer skill stack**. Each layer has a distinct responsibility:

```
┌─────────────────────────────────────────────────────────────┐
│  Layer 1: GSD (Project Management)                          │
│  └── /gsd-new-project, /gsd-plan-phase, /gsd-execute-phase  │
│  └── WHAT to build, WHEN to build it, tracking progress     │
├─────────────────────────────────────────────────────────────┤
│  Layer 2: Superpowers (Workflow Orchestration)              │
│  └── brainstorming, writing-plans, executing-plans          │
│  └── HOW to move through the development cycle              │
├─────────────────────────────────────────────────────────────┤
│  Layer 3: Matt Pocock (Execution Guardrails)                │
│  └── mattpocock-tdd, mattpocock-diagnose, mattpocock-grill  │
│  └── DON'T do these anti-patterns while executing           │
├─────────────────────────────────────────────────────────────┤
│  Layer 4: ECC Skills (Domain Knowledge)                     │
│  └── frontend-patterns, backend-patterns, docker-patterns   │
│  └── DOMAIN expertise: Vue, Elysia, Prisma, Security        │
└─────────────────────────────────────────────────────────────┘
```

### Layer 1: GSD — Project Management

**When to use**: New feature, large refactor, or complex multi-step work

```
/gsd-new-project     → Creates PROJECT.md, REQUIREMENTS.md, ROADMAP.md
/gsd-discuss-phase N → Captures your preferences for the phase
/gsd-plan-phase N    → Researches and creates atomic execution plans
/gsd-execute-phase N → Executes plans in waves with verification
```

**GSD replaces**: Manual roadmap tracking, scattered TODOs, context rot
**GSD outputs**: `.plans/`, `ROADMAP.md`, `STATE.md`, per-phase plans

**Installed commands** (`.claude/commands/gsd/`):
- `new-project.md` — Initialize project structure
- `discuss-phase.md` — Capture preferences for a phase  
- `plan-phase.md` — Research and create atomic plans
- `execute-phase.md` — Execute plans with verification
- `help.md` — Show available commands
- `update.md` — Update project state

**Usage in OpenCode**: Read the command file, then follow its instructions:
```
Read .claude/commands/gsd/new-project.md
```
Then execute the workflow described in the file.

### Layer 2: Superpowers — Workflow Orchestration

**When to use**: Every development session, inside or outside GSD phases

| Trigger | Skill | Purpose |
|---|---|---|
| Starting any work | `brainstorming` | Explore requirements |
| Have requirements | `writing-plans` | Create executable plan |
| Plan approved | `using-git-worktrees` | Isolate feature branch |
| Writing code | `test-driven-development` | RED → GREEN → REFACTOR |
| Executing plan | `executing-plans` | Run with checkpoints |
| Bug encountered | `systematic-debugging` | Diagnose before fix |
| Claiming done | `verification-before-completion` | Evidence first |
| Code complete | `requesting-code-review` | Verify against reqs |
| Review feedback | `receiving-code-review` | Validate suggestions |
| Work finished | `finishing-a-development-branch` | Merge/PR/cleanup |
| Parallel tasks | `dispatching-parallel-agents` | Parallel execution |
| Subtasks in plan | `subagent-driven-development` | Delegate in session |

### Layer 3: Matt Pocock — Execution Guardrails

**When to use**: Load alongside workflow skills as behavioral constraints

| Guardrail | Trigger | Prevents |
|---|---|---|
| `mattpocock-tdd` | Before writing implementation | Stub filling, horizontal slicing |
| `mattpocock-diagnose` | When debugging | Yak shaving, guessing fixes |
| `mattpocock-grill-me` | Before committing | Missing edge cases, giving up early |
| `mattpocock-grill-with-docs` | When reviewing API/contracts | Interface drift from docs |
| `mattpocock-architecture` | Adding modules or refactoring | Wrong abstractions |
| `mattpocock-zoom-out` | PR review or large refactor | Losing sight of overall goal |

### Layer 4: ECC Skills — Domain Knowledge

**When to use**: Load based on the technical domain of the task

| Domain | Skills |
|---|---|
| Frontend UI | `frontend-design` + `teaching-plan-ui-patterns` |
| Backend API | `backend-patterns` + `api-design` + `nestjs-patterns` |
| Database | `postgres-patterns` + `database-migrations` |
| Docker/DevOps | `docker-patterns` + `deployment-patterns` |
| Security | `security-review` + `nodejs-keccak256` |
| Testing | `e2e-testing` + `playwright` + `tdd-workflow` |
| Code Quality | `typescript-reviewer` + `code-reviewer` + `coding-standards` |

---

## Complete Development Workflow

### With GSD (Complex Features) — **INSTALLED**

```
Read .claude/commands/gsd/new-project.md
  → Read .claude/commands/gsd/discuss-phase.md
    → Read .claude/commands/gsd/plan-phase.md
      → Read .claude/commands/gsd/execute-phase.md
        └── Superpowers orchestrate each plan execution
        └── Matt Pocock guardrails enforce discipline
        └── ECC skills provide domain knowledge
```

### Without GSD (Quick Fixes / Small Tasks)

```
brainstorm ──→ plan ──→ worktree ──→ TDD ──→ execute ──→ verify ──→ review ──→ finish
    │           │           │          │          │          │          │          │
    ▼           ▼           ▼          ▼          ▼          ▼          ▼          ▼
writing-    writing-    using-     test-     executing  verification  requesting  finishing-
skills      plans       git-       driven-   plans      before-       code-       a-dev-
                        worktrees  development           completion    review      branch
```

---

## Design System Workflow

Every UI change follows this pipeline (independent of GSD/Superpowers):

```
DESIGN.md ──→ npm run design:shape ──→ implement ──→ impeccable ──→ commit
```

### Step 1: Consult DESIGN.md

Before writing UI code:

```bash
cd frontend
npm run design:shape    # View current design tokens
```

Key references:
- `DESIGN.md` — token definitions (colors, fonts, spacing, shadows)
- `PRODUCT.md` — brand voice and design principles
- `CONTEXT.md` — domain vocabulary

### Step 2: Implement with Tokens

Use Tailwind CSS with design tokens. Never hardcode colors:

```vue
<!-- Good -->
<div class="bg-card rounded-lg shadow-warm p-6">
  <h3 class="font-display text-xl text-primary">教案质量评分</h3>
</div>

<!-- Bad -->
<div style="background: #fff; border-radius: 12px; padding: 24px;">
  <h3 style="font-size: 20px; color: #333;">教案质量评分</h3>
</div>
```

### Step 3: Audit with impeccable

After implementation, before commit:

```bash
cd frontend
bunx impeccable detect src/
```

Rules enforced:
- `pure-black-white` — No `#000000` or `#ffffff`
- `gray-on-color` — No gray text on colored backgrounds
- `overused-radius` — Buttons 4px, cards 8px, no pill buttons
- `overused-font` — Body text uses `Inter` / `Noto Sans SC`
- `bounce-easing` — Use `cubic-bezier(0.4, 0, 0.2, 1)` for animations

### Step 4: Self-Review

Load `mattpocock-grill-me` and check:
- Props have complete type definitions?
- Loading and error states handled?
- Colors use tokens, not hardcoded values?
- ECharts instances cleaned up on unmount?

---

## Tech Stack Reference

### Frontend
| Technology | Version | Purpose |
|---|---|---|
| Vue | ^3.5.27 | Progressive framework |
| TypeScript | ~5.9.3 | Type safety |
| Vite | ^7.2.4 | Build tool |
| TipTap | ^3.19.0 | Headless rich text editor |
| Pinia | ^3.0.4 | State management |
| Tailwind CSS | ^4.1.18 | Atomic CSS |
| ECharts | ^6.0.0 | Data visualization |
| Vitest | ^4.0.18 | Unit testing |

### Backend
| Technology | Version | Purpose |
|---|---|---|
| Bun | ^1.0 | Runtime |
| Elysia.js | ^1.4.22 | HTTP framework |
| TypeScript | ^5 | Type safety |
| Prisma | ^7.3.0 | ORM |
| PostgreSQL | 16 | Database |
| Zod | ^4.3.6 | Runtime validation |

---

## Common Commands

```bash
# GSD (installed at .claude/commands/gsd/)
Read .claude/commands/gsd/new-project.md      # Initialize new project
Read .claude/commands/gsd/discuss-phase.md    # Discuss phase N
Read .claude/commands/gsd/plan-phase.md       # Plan phase N
Read .claude/commands/gsd/execute-phase.md    # Execute phase N

# Start development environment
docker-compose up -d

# Backend (in backend/)
bun dev                 # Development mode
bun test                # Run tests
bun run db:migrate      # Database migration
bun run db:generate     # Generate Prisma Client
bun run db:seed         # Seed data

# Frontend (in frontend/)
bun dev                 # Development mode
bun test                # Run tests
bun run build           # Production build
bun run design:shape    # Check design tokens
bun run design:craft    # Export Tailwind tokens
bunx impeccable detect src/   # Design audit

# Docker
docker-compose logs -f [service]
docker-compose restart [service]
docker-compose down -v  # Full reset with volumes
```

---

## Code Standards

### TypeScript
- Strict mode enabled
- Explicit return types on all functions
- No `any` — use `unknown` with type guards

### Vue 3
- Composition API with `<script setup>`
- Explicit prop types
- Events in kebab-case

### Git Commits
```
<type>(<scope>): <subject>

<body>
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

---

*Document version: v4.2*  
*Last updated: 2026-05-01*
