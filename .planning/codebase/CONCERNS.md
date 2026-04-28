---
last_mapped_commit: a192534
mapped_at: 2026-04-28
---

# Technical Debt and Concerns

## HIGH Priority

### Registration allows ADMIN role self-selection
- File: backend/src/routes/auth.ts:73-85
- Public registration accepts role field, allowing any user to register as ADMIN
- Impact: Direct privilege escalation vulnerability
- Fix: Remove role from registration input, default to TEACHER

### Hardcoded JWT fallback secret
- File: backend/src/middleware/auth.ts:10-12
- Falls back to hardcoded secret when JWT_SECRET env var missing
- Impact: Attackers can forge JWT tokens if env misconfigured
- Fix: Fail fast if JWT_SECRET not set, remove fallback

### Default DATABASE_URL fallback
- File: backend/src/lib/prisma.ts:9-12
- Falls back to postgresql://postgres:postgres@localhost:5432/teaching_plan
- Impact: May connect to wrong DB in production; credentials in source
- Fix: Fail fast if DATABASE_URL not set

### Plaintext secrets in docker-compose
- File: docker-compose.yml:47-50
- JWT_SECRET and DB password in plaintext, NODE_ENV=production with dev bind mounts
- Impact: Secrets in version control, dev/prod config confusion
- Fix: Use Docker secrets or env_file, separate dev/prod compose

## MEDIUM Priority

### EditorView.vue is 8328 lines
- File: frontend/src/views/EditorView.vue
- Monolithic component with TODO at line 8031
- Fix: Extract into sub-components and composables

### AcademicWorkbenchView.vue is 2866 lines
- File: frontend/src/views/AcademicWorkbenchView.vue
- Second largest component, complex workbench logic
- Fix: Extract domain-specific sub-components

### Analytics memory aggregation
- File: backend/src/routes/analytics.ts
- Loads all data then aggregates in memory, no pagination
- Impact: Will degrade as data grows
- Fix: Move aggregation to SQL level, add pagination

### Teaching plan sync chain
- File: backend/src/routes/teaching-plans.ts
- Legacy mirror sync with long transaction chains (multiple find/update in single tx)
- Impact: Race conditions and data inconsistency risk
- Fix: Simplify sync logic, add error recovery

### Export service has zero tests
- Directory: export-service/ — no test files found
- Fix: Add pytest suite for export endpoints

### No CI/CD
- Missing .github/workflows/ directory
- Fix: Add GitHub Actions for test/lint/build

## LOW Priority

### Stale entry file
- backend/index.ts (1 line Bun scaffold) conflicts with real entry backend/src/index.ts
- Fix: Delete stale file

### Misleading documentation
- README.md:150-152 references non-existent docker-compose.prod.yml
- CLAUDE.md describes validation as Zod but code uses TypeBox
- backend/README.md says bun run index.ts but should be bun run src/index.ts
- Fix: Update docs to match codebase reality

### Dependency mismatch
- backend/package.json installs pg despite CLAUDE.md saying don't use pg
- Fix: Update CLAUDE.md to acknowledge pg is needed for Prisma adapter

### Single TODO in source
- frontend/src/views/EditorView.vue:8031 — unhandled load failure in editor
- Fix: Address during EditorView refactor
