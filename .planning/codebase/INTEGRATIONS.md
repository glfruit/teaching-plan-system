---
last_mapped_commit: a192534
mapped_at: 2026-04-28
---

# Integrations

## Frontend to Backend
- Vite dev proxy: /api -> VITE_API_TARGET (default http://localhost:3000), strips /api prefix
- Auth: Authorization: Bearer token via axios interceptors (frontend/src/stores/auth.ts)

## Backend to Database
- Prisma with @prisma/adapter-pg + pg driver
- DATABASE_URL env var, fallback to postgresql://postgres:postgres@localhost:5432/teaching_plan
- Schema: backend/prisma/schema.prisma, provider postgresql

## Backend to Export Service
- HTTP fetch, EXPORT_SERVICE_URL env var (default http://export-service:8000)
- POST /export/word (DOCX generation), GET /health
- Route file: backend/src/routes/export.ts

## Authentication Flow
1. POST /auth/login -> JWT signed with JWT_SECRET
2. Frontend stores token+user in localStorage
3. API calls include Authorization: Bearer header
4. Backend authMiddleware + requireAuth decorator
5. Router guard checks authStore.initUser(), admin role for protected routes

## External Services
None. Self-contained monorepo.

## Default Accounts
- admin/admin123 (ADMIN), teacher1/teacher123 (TEACHER)
