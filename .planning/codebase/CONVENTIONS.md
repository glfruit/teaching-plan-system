---
last_mapped_commit: a192534
mapped_at: 2026-04-28
---

# Conventions

## TypeScript
- strict: true, noUnusedLocals: true, noUnusedParameters: true
- No any type (project convention)
- Target: ESNext, Module: ESNext

## Vue Components
- script setup lang="ts" always
- Props with explicit types via defineProps
- Tailwind-first styling (no separate CSS for components)
- Views: *View.vue in src/views/
- Components: src/components/
- Editor-specific: src/components/editor-nodes/

## Backend (Elysia.js)
- Route files export *Routes Elysia plugins
- Validation: TypeBox (t.Object, t.String, t.Optional) — NOT Zod
- Unified response: { success: true, data: ... }
- Auth: requireAuth decorator from middleware/auth.ts
- Co-located tests: routes/*.test.ts

## Git Commit Format
<type>(<scope>): <subject> — types: feat/fix/refactor/docs/test/chore/perf/ci

## Naming Conventions
| Item | Convention | Example |
|------|-----------|---------|
| Vue views | PascalCase + View suffix | HomeView.vue |
| Pinia stores | camelCase with use prefix | useAuthStore |
| Backend routes | camelCase + Routes suffix | teachingPlanRoutes |
| DB models | PascalCase singular | TeachingPlan |

## Import Patterns
- Frontend: import from @/stores/auth (path alias @ -> src/)
- Backend: relative imports within src/
- No barrel exports except editor-nodes/index.ts and analytics/index.ts

## Error Handling
- Backend: try/catch in route handlers, return { success: false, error: message }
- Frontend: API layer unwraps success/data, throws on failure
- No global error boundary in Vue

## Important Distinctions
- backend/index.ts is STALE — real entry is backend/src/index.ts
- README mentions Zod but code uses TypeBox — follow CODE not docs
- backend/README.md says bun run index.ts but should be bun run src/index.ts
