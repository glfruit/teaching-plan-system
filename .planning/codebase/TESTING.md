---
last_mapped_commit: a192534
mapped_at: 2026-04-28
---

# Testing

## Test Frameworks

| Service | Framework | Command |
|---------|-----------|---------|
| Frontend | Vitest + @vue/test-utils (jsdom) | bun test |
| Backend | Bun test runner (bun:test) | bun test |
| Export Service | None | — |

## Test File Locations
- frontend/src/views/*.test.ts — Component tests
- frontend/src/views/*-view-model.test.ts — Pure logic tests
- backend/src/routes/*.test.ts — Route handler tests
- backend/src/test-utils/withDatabase.ts — DB test helper

## Key Patterns

### Backend: describeWithDatabase
- Skips tests if DATABASE_URL not set
- Clean DB state between tests

### Backend: app.handle(new Request(...))
- Tests call Elysia app directly, no HTTP server needed

### Frontend: vi.mock + Vue Test Utils
- Mocks API stores, mounts with Pinia/Router plugins

## Coverage
- Frontend: bun run test:coverage
- Backend: No coverage configuration
- Export Service: No tests

## CI/CD
Not configured. No .github/workflows/ directory exists.

## Coverage Gaps
| Area | Status | Risk |
|------|--------|------|
| Auth security | Partial — role escalation not tested | HIGH |
| Export service | No tests | MEDIUM |
| Editor nodes | No tests for TipTap nodes | MEDIUM |
| Analytics aggregation | Logic tested but not at scale | LOW |
| Docker integration | No tests | LOW |
