---
last_mapped_commit: a192534
mapped_at: 2026-04-28
---

# 技术栈映射 | Tech Stack Mapping

教案管理系统 monorepo 的运行时、语言、框架与工具清单。

## 1. Languages & Runtimes

| 语言/运行时 | 版本 | 用途 |
|------------|------|------|
| TypeScript | ~5.9.3 (frontend) / ^5 (backend peer) | 全栈类型安全 |
| Python | 3.x (未锁定具体版本) | 导出服务 |
| Bun | 1.3.8 (devDependencies @types/bun) | 后端运行时 + 包管理 |
| Node.js 兼容 | Elysia/Vite 依赖 | 开发与构建 |

## 2. Frontend Stack

| 包名 | 版本 | 用途 |
|------|------|------|
| vue | ^3.5.27 | 渐进式前端框架 |
| vue-router | 4 | 路由管理 |
| pinia | ^3.0.4 | 状态管理 |
| @tiptap/vue-3 | ^3.19.0 | TipTap Vue 3 集成 |
| @tiptap/starter-kit | ^3.19.0 | 富文本编辑器核心 |
| @tiptap/extension-image | ^3.19.0 | 图片插入 |
| @tiptap/extension-table | ^3.19.0 | 表格支持 |
| @tiptap/extension-table-cell | ^3.19.0 | 表格单元格 |
| @tiptap/extension-table-header | ^3.19.0 | 表头 |
| @tiptap/extension-table-row | ^3.19.0 | 表格行 |
| @tiptap/extension-underline | ^3.19.0 | 下划线 |
| @tiptap/suggestion | ^3.19.0 | Slash 菜单建议层 |
| echarts | ^6.0.0 | 数据可视化图表库 |
| axios | ^1.13.4 | HTTP 客户端 |
| tailwindcss | ^4.1.13 | 原子化 CSS 框架 |
| @tailwindcss/postcss | ^4.1.13 | Tailwind PostCSS 插件 |
| autoprefixer | ^10.4.24 | CSS 前缀自动添加 |
| postcss | ^8.5.6 | PostCSS 处理 |
| vite | ^7.2.4 | 构建工具 + 开发服务器 |
| vitest | ^4.0.18 | 单元测试框架 |
| @vitejs/plugin-vue | ^6.0.4 | Vue 单文件组件支持 |
| @vue/test-utils | ^2.4.6 | Vue 组件测试工具 |
| @testing-library/vue | ^8.1.0 | 测试库集成 |
| happy-dom | ^20.5.0 | DOM 模拟 (测试) |
| jsdom | ^28.0.0 | DOM 模拟 (测试) |
| @pinia/testing | ^1.0.3 | Pinia 测试工具 |
| typescript | ~5.9.3 | 类型系统 |
| @types/bun | ^1.3.8 | Bun 类型定义 |

**构建配置** (`frontend/vite.config.ts`):
- 手动代码分割: `editor-core` (TipTap), `analytics-core` (ECharts)
- 开发代理: `/api` → `http://localhost:3000` (后端)
- 环境变量: `VITE_API_TARGET` 控制 API 目标地址

## 3. Backend Stack

| 包名 | 版本 | 用途 |
|------|------|------|
| elysia | ^1.4.22 | HTTP 服务端框架 |
| @elysiajs/cors | ^1.4.1 | CORS 中间件 |
| @elysiajs/jwt | ^1.4.0 | JWT 认证插件 |
| prisma | ^7.3.0 | ORM 工具 |
| @prisma/client | ^7.3.0 | Prisma 客户端 |
| @prisma/adapter-pg | ^7.3.0 | PostgreSQL 适配器 |
| pg | ^8.18.0 | PostgreSQL 驱动 |
| bcryptjs | ^3.0.3 | 密码哈希 |
| lru-cache | ^11.2.5 | LRU 缓存 |
| exceljs | ^4.4.0 | Excel 文件生成 |
| pdfkit | ^0.17.2 | PDF 生成 |
| vue-sonner | ^2.0.9 | Toast 通知 (前端依赖) |
| typescript | ^5 (peer) | 类型系统 |
| @types/bcryptjs | ^3.0.0 | 类型定义 |
| @types/pdfkit | ^0.17.4 | 类型定义 |

**验证方式**: 使用 Elysia 内置的 TypeBox (`t.Object`, `t.String`, `t.Optional`)，**非 Zod**。核心路由遵循此约定。

**注意**: `backend/package.json` 中列出了 `zod`，但根据项目规范 (`CLAUDE.md`)，核心 API 验证应使用 TypeBox。

**入口点**: 
- 真实入口: `backend/src/index.ts`
- 陈旧文件: `backend/index.ts` (旧 Bun 脚手架，勿用)

## 4. Export Service Stack

| 包名 | 版本 | 用途 |
|------|------|------|
| fastapi | 0.115.0 | Python Web 框架 |
| uvicorn[standard] | 0.32.0 | ASGI 服务器 |
| python-docx | 1.1.2 | Word (.docx) 文档生成 |
| pydantic | 2.9.0 | 数据验证与设置管理 |

## 5. TypeScript 配置要点

### Frontend (`frontend/tsconfig.json`)
- `strict: true`
- `noUnusedLocals: true`
- `noUnusedParameters: true`
- `erasableSyntaxOnly: true`
- `noFallthroughCasesInSwitch: true`
- `noUncheckedSideEffectImports: true`
- `moduleResolution: bundler` (Vite)
- `noEmit: true`
- `target: ES2022`

### Backend (`backend/tsconfig.json`)
- `strict: true`
- `noUnusedLocals: true`
- `noUnusedParameters: true`
- `noFallthroughCasesInSwitch: true`
- `noUncheckedIndexedAccess: true`
- `noImplicitOverride: true`
- `moduleResolution: bundler` (Bun)
- `noEmit: true`
- `target: ESNext`

## 6. Docker Services

| Service | 镜像/构建 | 端口映射 | 环境变量 | 依赖 |
|---------|-----------|----------|----------|------|
| postgres | `postgres:16-alpine` | 5433:5432 | POSTGRES_USER/PASSWORD/DB | — |
| export-service | `./export-service/Dockerfile` | 8001:8000 | PYTHONUNBUFFERED=1 | postgres (健康检查) |
| backend | `./backend/Dockerfile` (Bun) | 3000:3000 | NODE_ENV=production, DATABASE_URL, JWT_SECRET, EXPORT_SERVICE_URL | postgres, export-service |
| frontend | `./frontend/Dockerfile` (Vite) | 5173:5173 | VITE_API_BASE=/api | backend |

**卷挂载** (开发模式):
- backend: `./backend:/app` + 匿名卷 `/app/node_modules`
- frontend: `./frontend:/app` + 匿名卷 `/app/node_modules`

**健康检查**: 所有服务均配置了健康检查端点。

**网络**: 默认 bridge 网络，服务间通过服务名通信。

## 7. Dev vs Prod Gap Notes

| 维度 | 开发环境 | 生产环境 | Gap / 风险 |
|------|----------|----------|------------|
| 后端运行时 | Bun (watch 模式) | Bun (NODE_ENV=production) | Dockerfile 需区分 dev/prod 构建阶段 |
| 前端构建 | Vite dev server (5173) | Nginx 托管静态文件 (需额外配置) | 缺少 `docker-compose.prod.yml` (README 引用但文件不存在) |
| 数据库迁移 | 手动 `bun run db:migrate` | 需在容器启动时自动执行 | docker-compose 未配置迁移初始化脚本 |
| 环境变量 | `.env` 本地文件 | Docker secrets / env 文件 | JWT_SECRET 等敏感信息硬编码在 compose 中 |
| 日志 | 控制台输出 | 需配置日志驱动 (json-file/syslog) | 未配置 |
| 健康检查 | 各服务均有 | 同上 | ✅ 已配置 |
| 卷持久化 | postgres_data volume | 同上 | ✅ 已配置 |
| 网络 | 默认 bridge | 同上 | ✅ 基础网络 OK |

**关键缺失**:
- `docker-compose.prod.yml` 不存在但 README 引用
- 前端生产构建未配置 Nginx 反向代理
- 无 CI/CD 工作流 (`.github/workflows/` 缺失)
- 无 Makefile 统一命令入口

---

**生成时间**: 2026-04-28  
**数据来源**: frontend/package.json, backend/package.json, export-service/requirements.txt, docker-compose.yml, frontend/tsconfig.json, backend/tsconfig.json, frontend/vite.config.ts
