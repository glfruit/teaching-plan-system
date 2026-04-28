---
title: Teaching Plan System - Architecture Overview
version: 1.0
last_updated: 2026-04-28
maintainer: Architecture Team
---

# Teaching Plan System - Architecture Overview

## 1. System Purpose

面向高职院校教师的教案编写与管理平台。支持课程大纲、授课计划、教案（1课时/份）、资源管理、协作与导出。

## 2. High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      Frontend (Vue 3)                       │
│  TipTap Editor + ECharts + Pinia + Vue Router              │
└───────────────────────────┬─────────────────────────────────┘
                            │ HTTP/REST (proxy /api)
┌───────────────────────────▼─────────────────────────────────┐
│                    Backend (Elysia.js + Bun)                │
│  Prisma ORM + PostgreSQL + JWT Auth + File Upload          │
└───────────────────────────┬─────────────────────────────────┘
                            │ internal HTTP
┌───────────────────────────▼─────────────────────────────────┐
│              Export Service (Python FastAPI)                 │
│              python-docx → .docx generation                 │
└─────────────────────────────────────────────────────────────┘
```

**架构原则：**
- 前后端分离（Frontend ↔ Backend ↔ Export Service）
- 单体仓库（Monorepo）管理三个独立服务
- Backend 作为核心协调层，连接前端与导出服务
- 数据持久化通过 Prisma ORM 抽象，支持 PostgreSQL

## 3. Technology Stack

| Layer | Technology | Rationale |
|-------|------------|-----------|
| **Frontend** | Vue 3 (Composition API) | 响应式 UI，生态成熟 |
| | Vite | 快速构建，HMR |
| | TipTap | 富文本编辑器，基于 ProseMirror，可扩展 |
| | Pinia | 轻量状态管理 |
| | Tailwind CSS | 原子化 CSS，快速样式 |
| | ECharts | 数据可视化（统计图表） |
| **Backend** | Elysia.js (Bun) | 高性能，TypeScript 原生，类 Express 易用 |
| | Prisma ORM | 类型安全，迁移管理 |
| | PostgreSQL | 关系型数据，可靠 |
| | JWT | 无状态认证 |
| | Bun native test runner | 快速测试 |
| **Export** | Python FastAPI | 文档生成生态成熟 |
| | python-docx | .docx 格式控制精确 |
| | Uvicorn | ASGI 服务器 |
| **DevOps** | Docker Compose | 多服务编排 |
| | Git | 版本控制 |
| | ESLint + Prettier | 代码质量 |

## 4. Data Model (Prisma)

```prisma
model User {
  id        String   @id @default(cuid())
  email     String   @unique
  password  String
  name      String
  role      Role     @default(TEACHER)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  courses       Course[]
  lessonPlans   LessonPlan[]
  resources     Resource[]
  collaborations Collaboration[]
}

model Course {
  id          String   @id @default(cuid())
  title       String
  code        String   @unique
  description String?
  credits     Int
  hours       Int      // 总学时
  teacherId   String
  teacher     User     @relation(fields: [teacherId], references: [id])
  syllabus    Syllabus?
  createdAt   DateTime @default(now())
  updatedAt   DateTime @updatedAt

  lessonPlans LessonPlan[]
  outcomes    LearningOutcome[]
}

model Syllabus {
  id        String   @id @default(cuid())
  courseId  String   @unique
  course    Course   @relation(fields: [courseId], references: [id])
  content    Json?    // 结构化大纲内容
  version   Int      @default(1)
  status    SyllabusStatus @default(DRAFT)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}

model LessonPlan {
  id          String   @id @default(cuid())
  title       String
  courseId    String
  course      Course   @relation(fields: [courseId], references: [id])
  teacherId   String
  teacher     User     @relation(fields: [teacherId], references: [id])
  weekNumber  Int
  lessonDate  DateTime
  duration    Int      // 分钟
  content     Json?    // TipTap JSON 内容
  status      LessonPlanStatus @default(DRAFT)
  version    Int      @default(1)
  createdAt   DateTime @default(now())
  updatedAt   DateTime @updatedAt

  resources   LessonPlanResource[]
  objectives  LessonPlanObjective[]
}

model Resource {
  id          String   @id @default(cuid())
  name        String
  type        ResourceType
  url         String
  mimeType    String?
  size        Int?
  uploadedBy  String
  uploader    User     @relation(fields: [uploadedBy], references: [id])
  tags        String[] // 标签数组
  createdAt   DateTime @default(now())
  updatedAt   DateTime @updatedAt

  lessonPlans LessonPlanResource[]
}

model Collaboration {
  id         String   @id @default(cuid())
  userId     String
  user       User     @relation(fields: [userId], references: [id])
  lessonPlanId String
  lessonPlan LessonPlan @relation(fields: [lessonPlanId], references: [id])
  role       CollaborationRole // OWNER, EDITOR, VIEWER
  createdAt  DateTime @default(now())
  updatedAt  DateTime @updatedAt

  @@unique([userId, lessonPlanId])
}

model LearningOutcome {
  id        String   @id @default(cuid())
  courseId  String
  course    Course   @relation(fields: [courseId], references: [id])
  code      String   // 如 "PO-1"
  description String
  level     OutcomeLevel // 知识、技能、素养
  createdAt DateTime @default(now())
}

model LessonPlanResource {
  lessonPlanId String
  lessonPlan   LessonPlan @relation(fields: [lessonPlanId], references: [id])
  resourceId   String
  resource     Resource   @relation(fields: [resourceId], references: [id])
  usageType    ResourceUsageType // 课前/课中/课后

  @@id([lessonPlanId, resourceId])
}

model LessonPlanObjective {
  lessonPlanId String
  lessonPlan   LessonPlan @relation(fields: [lessonPlanId], references: [id])
  outcomeId    String
  outcome      LearningOutcome @relation(fields: [outcomeId], references: [id])

  @@id([lessonPlanId, outcomeId])
}

enum Role {
  ADMIN
  TEACHER
  STUDENT
}

enum SyllabusStatus {
  DRAFT
  REVIEW
  APPROVED
  ARCHIVED
}

enum LessonPlanStatus {
  DRAFT
  REVIEW
  PUBLISHED
  ARCHIVED
}

enum ResourceType {
  DOCUMENT
  VIDEO
  AUDIO
  IMAGE
  LINK
  OTHER
}

enum CollaborationRole {
  OWNER
  EDITOR
  VIEWER
}

enum OutcomeLevel {
  KNOWLEDGE
  SKILL
  QUALITY
}

enum ResourceUsageType {
  PRE_CLASS
  IN_CLASS
  POST_CLASS
}
```

## 5. API Design (RESTful)

### Base URL
- Development: `http://localhost:3000`
- Production: `https://api.teachingplan.example.com`

### Authentication
- JWT Bearer token in `Authorization` header
- Token 有效期：24 小时
- 刷新机制：`POST /api/auth/refresh`

### Endpoint Groups

| Group | Prefix | Description |
|-------|--------|-------------|
| Auth | `/api/auth` | 登录、注册、令牌刷新 |
| Users | `/api/users` | 用户管理（管理员） |
| Courses | `/api/courses` | 课程 CRUD、大纲管理 |
| Lesson Plans | `/api/lesson-plans` | 教案 CRUD、内容编辑 |
| Resources | `/api/resources` | 资源上传、列表、标签 |
| Collaboration | `/api/collaborations` | 共享与权限 |
| Analytics | `/api/analytics` | 统计报表 |
| Export | `/api/export` | 触发导出任务 |

### 关键端点示例

```typescript
// 认证
POST   /api/auth/login           { email, password } → { token, user }
POST   /api/auth/refresh         { refreshToken } → { token }

// 课程
GET    /api/courses              → Course[]
GET    /api/courses/:id          → CourseDetail
POST   /api/courses              → CreateCourse
PUT    /api/courses/:id          → UpdateCourse
DELETE /api/courses/:id          → DeleteCourse
POST   /api/courses/:id/syllabus → UploadSyllabus

// 教案
GET    /api/lesson-plans         → LessonPlan[]
GET    /api/lesson-plans/:id     → LessonPlanDetail (with content)
POST   /api/lesson-plans         → CreateLessonPlan
PUT    /api/lesson-plans/:id     → UpdateLessonPlan
PATCH  /api/lesson-plans/:id/content → UpdateContent (TipTap JSON)
POST   /api/lesson-plans/:id/export → CreateExportTask

// 资源
POST   /api/resources            → UploadResource (multipart/form-data)
GET    /api/resources             → Resource[]
GET    /api/resources/:id         → ResourceDetail
DELETE /api/resources/:id         → DeleteResource

// 协作
GET    /api/collaborations/:lessonPlanId/users → Collaborators[]
POST   /api/collaborations       → InviteUser (email, role)
DELETE /api/collaborations/:id   → RemoveCollaborator

// 导出
GET    /api/export/tasks/:id     → ExportTaskStatus
GET    /api/export/download/:id  → Download .docx file
```

### 响应格式
```json
{
  "success": true,
  "data": { ... },
  "pagination": { "page": 1, "total": 100, "pageSize": 20 },
  "error": null
}
```

### 错误处理
- `400` 参数错误
- `401` 未认证
- `403` 无权限
- `404` 资源不存在
- `409` 冲突（如重复课程代码）
- `500` 服务器错误

## 6. Frontend Architecture

### 目录结构（src/）
```
src/
├── main.ts              # 应用入口
├── App.vue              # 根组件，路由配置
├── router/              # Vue Router 路由
│   └── index.ts
├── stores/              # Pinia 状态管理
│   ├── auth.ts          # 认证状态
│   ├── courses.ts       # 课程数据
│   └── lessonPlans.ts   # 教案数据
├── components/          # 可复用组件
│   ├── common/          # 通用 UI（按钮、表单、模态框）
│   ├── editor/          # TipTap 编辑器封装
│   ├── course/          # 课程相关组件
│   └── lesson-plan/     # 教案相关组件
├── views/               # 页面级组件
│   ├── DashboardView.vue
│   ├── CourseListView.vue
│   ├── CourseDetailView.vue
│   ├── LessonPlanEditorView.vue  # 核心编辑器页面
│   ├── ResourceLibraryView.vue
│   └── AnalyticsView.vue
├── services/            # API 客户端
│   └── api.ts           # Axios 实例 + 拦截器
├── types/               # TypeScript 类型定义
│   └── index.ts
├── utils/               # 工具函数
│   ├── date.ts
│   └── validation.ts
└── assets/              # 静态资源
```

### 状态管理（Pinia）
- **authStore**: 用户信息、token、登录状态
- **courseStore**: 当前课程列表、选中的课程
- **lessonPlanStore**: 当前教案、编辑内容、草稿自动保存
- **resourceStore**: 资源列表、上传进度

### 核心编辑器（TipTap）
- 自定义节点：课程目标、教学重难点、时间分配、资源引用
- 扩展：协作光标（可选）、版本历史、评论
- 输出格式：JSON（存储）+ HTML（预览）+ Markdown（导出）

## 7. Backend Architecture

### 目录结构（src/）
```
src/
├── index.ts              # 应用入口，Elysia 实例化
├── plugins/              # Elysia 插件
│   ├── auth.ts           # JWT 认证插件
│   ├── cors.ts           # CORS 配置
│   ├── bodyParser.ts     # 请求体解析
│   └── validation.ts     # 请求验证（TypeBox）
├── routes/               # API 路由（按域划分）
│   ├── auth.ts           # 认证路由
│   ├── users.ts          # 用户管理
│   ├── courses.ts        # 课程与大纲
│   ├── lesson-plans.ts   # 教案管理
│   ├── resources.ts      # 资源管理
│   ├── collaborations.ts # 协作与权限
│   ├── analytics.ts      # 统计报表
│   └── export.ts         # 导出任务
├── controllers/          # 路由处理器（可选，Elysia 推荐内联）
├── services/             # 业务逻辑层
│   ├── authService.ts
│   ├── courseService.ts
│   ├── lessonPlanService.ts
│   ├── resourceService.ts
│   ├── collaborationService.ts
│   ├── analyticsService.ts
│   └── exportService.ts  # 调用 Python 导出服务
├── models/               # Prisma 客户端实例
│   └── prisma.ts
├── middleware/           # 自定义中间件
│   ├── errorHandler.ts   # 统一错误处理
│   ├── logger.ts         # 请求日志
│   └── rateLimiter.ts    # 限流
├── utils/                # 工具函数
│   ├── jwt.ts
│   ├── hash.ts           # 密码加密
│   └── validators.ts
├── types/                # TypeScript 类型
│   └── index.ts
└── config/               # 配置文件
    └── env.ts            # 环境变量
```

### 核心服务逻辑
- **AuthService**: 登录、注册、令牌颁发与验证、密码哈希（bcrypt）
- **CourseService**: 课程 CRUD、大纲版本管理、课程统计
- **LessonPlanService**: 教案 CRUD、内容版本控制、草稿自动保存、发布流程
- **ResourceService**: 文件上传（本地存储或 S3）、元数据索引、标签搜索
- **CollaborationService**: 共享邀请、权限检查（RBAC）、实时协作（可选 WebSocket）
- **AnalyticsService**: 教师教案数、课程覆盖率、资源使用率统计
- **ExportService**: 生成导出任务、调用 Python 服务、轮询状态、下载链接

### 中间件链
```
Request → CORS → BodyParser → Auth (JWT verify) → RateLimit → Route Handler → ErrorHandler → Response
```

### 错误处理
统一错误类 `AppError`，捕获所有异常，返回标准化 JSON：
```typescript
class AppError extends Error {
  constructor(
    public statusCode: number,
    public code: string,
    message: string,
    public details?: any
  ) {}
}
```

## 8. Export Service (Python FastAPI)

### 目录结构
```
export-service/
├── main.py               # FastAPI 应用入口
├── api/                  # API 路由
│   └── export.py
├── services/             # 业务逻辑
│   └── docx_generator.py # python-docx 模板引擎
├── models/               # Pydantic 模型
│   └── schemas.py
├── templates/            # .docx 模板文件
│   ├── lesson_plan_template.docx
│   └── syllabus_template.docx
├── utils/                # 工具
│   └── file_utils.py
├── requirements.txt
└── Dockerfile
```

### 导出流程
1. Backend 接收 `POST /api/export/lesson-plan/:id`
2. 创建 `ExportTask` 记录（状态：PENDING）
3. 异步调用 Python 服务 `POST /export/lesson-plan`（传递教案 ID、模板 ID）
4. Python 服务：
   - 从数据库查询教案数据
   - 加载 .docx 模板
   - 填充内容（标题、课程信息、教学目标、过程、资源）
   - 保存生成文件到 `exports/` 目录
   - 更新任务状态为 COMPLETED，返回文件路径
5. Backend 轮询任务状态，完成后返回下载 URL
6. 前端通过 `GET /api/export/download/:taskId` 下载文件

### 模板设计
- 使用 `python-docx` 操作 Word 文档
- 模板文件包含占位符（如 `{{title}}`, `{{teacher}}`, `{{content}}`）
- 支持页眉页脚、页码、学校 logo
- 样式：标题 1/2/3、正文、表格、代码块（等宽字体）

## 9. Database Schema (Prisma)

详见第 4 节 Data Model。关键表：
- **User**: 用户账户
- **Course**: 课程
- **Syllabus**: 教学大纲（1:1 关联 Course）
- **LessonPlan**: 教案（多对一 Course）
- **Resource**: 教学资源（可被多个教案引用）
- **Collaboration**: 教案协作权限
- **LearningOutcome**: 课程目标（关联 Course）
- **LessonPlanResource** & **LessonPlanObjective**: 关联表

索引：
- `Course.code` 唯一索引
- `LessonPlan(teacherId, weekNumber)` 复合索引（查询教师某周教案）
- `Resource(tags)` GIN 索引（PostgreSQL 数组搜索）
- `Collaboration(userId, lessonPlanId)` 唯一约束

## 10. Authentication & Authorization

### JWT 流程
1. 用户登录 → 验证密码 → 生成 accessToken (24h) + refreshToken (7d)
2. accessToken 包含 `userId`、`role`、`exp`
3. 后续请求在 `Authorization: Bearer <token>` 中携带
4. 中间件验证签名、过期时间，解析 `userId` 到 `req.user`
5. 刷新：`POST /api/auth/refresh` 用 refreshToken 获取新 accessToken

### RBAC 权限
| Role | 权限 |
|------|------|
| ADMIN | 所有操作（用户管理、数据导出、系统配置） |
| TEACHER | 自己的课程/教案 CRUD、协作邀请、资源上传、导出自己的教案 |
| STUDENT | 只读：查看课程大纲、下载公开资源（可选） |

权限检查中间件：
```typescript
function requireRole(roles: Role[]) {
  return (ctx: Context) => {
    if (!roles.includes(ctx.user.role)) {
      throw new AppError(403, 'FORBIDDEN', 'Insufficient permissions');
    }
  };
}
```

## 11. File Storage Strategy

### 资源文件（Resource）
- **开发环境**: 本地 `uploads/` 目录（.gitignore）
- **生产环境**: 对象存储（AWS S3 / 阿里云 OSS）
- 元数据存储在 `Resource` 表（name, type, size, url, tags）
- 文件命名：`{timestamp}-{uuid}-{originalName}` 避免冲突
- 大小限制：100MB（视频可单独配置）

### 导出文件（Export）
- 生成 .docx 文件保存到 `exports/` 目录或 S3
- 保留 30 天，定时任务清理过期文件
- 下载链接：`GET /api/export/download/:taskId`（临时签名 URL，有效期 1h）

## 12. Deployment & Environment

### 环境变量
```bash
# Backend (.env)
DATABASE_URL="postgresql://user:pass@localhost:5432/teaching_plan"
JWT_SECRET="your-secret-key"
NODE_ENV="development"
PORT=3000
CORS_ORIGIN="http://localhost:5173"
UPLOAD_DIR="./uploads"
EXPORT_SERVICE_URL="http://localhost:8000"

# Export Service (.env)
DATABASE_URL="postgresql://user:pass@localhost:5432/teaching_plan"
EXPORT_DIR="./exports"
TEMPLATE_DIR="./templates"
```

### Docker Compose (开发)
```yaml
version: '3.8'
services:
  postgres:
    image: postgres:16-alpine
    environment:
      POSTGRES_USER: teachingplan
      POSTGRES_PASSWORD: secret
      POSTGRES_DB: teaching_plan
    volumes:
      - pgdata:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  backend:
    build: ./backend
    command: bun dev
    volumes:
      - ./backend:/app
      - /app/node_modules
    ports:
      - "3000:3000"
    environment:
      DATABASE_URL: postgresql://teachingplan:secret@postgres:5432/teaching_plan
    depends_on:
      - postgres

  frontend:
    build: ./frontend
    volumes:
      - ./frontend:/app
      - /app/node_modules
    ports:
      - "5173:5173"
    depends_on:
      - backend

  export-service:
    build: ./export-service
    command: uvicorn main:app --reload --host 0.0.0.0 --port 8000
    volumes:
      - ./export-service:/app
    ports:
      - "8000:8000"
    depends_on:
      - postgres

volumes:
  pgdata:
```

### 生产部署建议
- **Backend + Frontend**: Vercel / Railway / AWS ECS（前端静态托管，后端容器）
- **Database**: AWS RDS / Supabase（PostgreSQL 托管）
- **Export Service**: AWS Lambda（按需执行）或独立 EC2/ECS 服务
- **Storage**: S3 / 阿里云 OSS
- **CI/CD**: GitHub Actions（测试、构建、部署）

## 12. Key Entry Points

### 用户流程
1. **登录** → `POST /api/auth/login` → JWT token 存储到 localStorage
2. **课程列表** → `GET /api/courses` → 显示教师课程
3. **创建教案** → 从课程详情页点击 "新建教案" → `POST /api/lesson-plans`
4. **编辑教案** → `LessonPlanEditorView.vue` → TipTap 编辑器 → 自动保存（debounce 500ms）→ `PATCH /api/lesson-plans/:id/content`
5. **上传资源** → 资源库页面 → 拖拽上传 → `POST /api/resources`
6. **导出** → 教案详情页 → "导出 Word" → `POST /api/lesson-plans/:id/export` → 轮询任务 → 下载
7. **协作** → 分享按钮 → 输入同事邮箱 → `POST /api/collaborations` → 对方收到邮件通知

### 代码入口
- **Frontend**: `frontend/src/main.ts` → `App.vue` → `router/index.ts` → 路由组件
- **Backend**: `backend/src/index.ts` → Elysia 插件加载 → 路由注册
- **Export**: `export-service/main.py` → FastAPI app → 路由 `/export`

## 13. Testing Strategy

### Frontend (Vitest + Vue Test Utils)
- 组件单元测试：按钮、表单、列表
- 组合式函数测试：useAuth、useCourse
- E2E：Playwright（关键用户流程：登录→创建教案→导出）

### Backend (Bun test)
- 单元测试：服务层（authService, courseService）
- 集成测试：API 路由（使用 `describeWithDatabase` 跳过无 DATABASE_URL）
- 测试模式：`app.handle(new Request(...))` 不启动 HTTP 服务器

### Export Service (pytest)
- 模板渲染测试：验证 .docx 生成内容
- 边界测试：超长内容、特殊字符、空字段

## 14. Known Technical Debts & Future Work

| Debt Item | Impact | Owner | Target |
|-----------|--------|-------|--------|
| Backend 测试覆盖率 < 60% | 中 | 后端团队 | v1.1 |
| 前端编辑器协作功能未实现 | 高（产品需求） | 前端团队 | v1.2 |
| 资源文件仅本地存储，无 CDN | 中 | 运维 | v1.1 |
| 导出服务无重试机制 | 低 | 后端 | v1.0 热修复 |
| 缺少移动端适配 | 中 | 前端 | v1.2 |
| 数据库无读写分离 | 低（当前并发低） | 后端 | v1.3 |

## 15. Glossary

| Term | Definition |
|------|------------|
| TipTap | 基于 ProseMirror 的现代富文本编辑器框架 |
| Prisma | TypeScript 原生 ORM，提供类型安全的数据访问 |
| Elysia.js | Bun 运行时的高性能 TypeScript Web 框架 |
| python-docx | Python 库，用于创建和修改 Word 文档 |
| JWT | JSON Web Token，无状态身份验证令牌 |
| RBAC | Role-Based Access Control，基于角色的访问控制 |
| Monorepo | 单个仓库管理多个服务/包 |
| HMR | Hot Module Replacement，热模块替换 |

---

**文档维护：** 任何架构变更需同步更新本文件并提交 PR 评审。
