# AGENTS.md - 教案管理系统开发指南

> 本文档面向 AI 编程助手，用于快速理解项目架构、开发规范和贡献流程。

## 项目概述

**教案管理系统**是一个面向高职院校教师的教案编写与管理平台，提供富文本教案编辑、模板管理、数据分析和文档导出功能。

### 核心功能
- **教案编辑**: 基于 TipTap/ProseMirror 的所见即所得编辑器，支持多媒体、表格、教学排版块
- **模板系统**: 可复用的教案模板库，支持快速创建教案
- **教学计划管理**: 学期计划、周计划和课程表管理
- **数据分析**: 工作量统计、执行分析、质量评分、趋势分析
- **文档导出**: Word/Excel/PDF 格式导出

### 技术架构
```
┌─────────────────────────────────────────────────────────────────┐
│                     Docker Compose 编排                         │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────────────┐ │
│  │  Frontend   │◄──►│   Backend   │◄──►│   PostgreSQL        │ │
│  │   Vue 3     │    │  Elysia.js  │    │      :5432          │ │
│  │   :5173     │    │   :3000     │    │                     │ │
│  └─────────────┘    └──────┬──────┘    └─────────────────────┘ │
│                            │                                    │
│                     ┌──────▼──────┐                            │
│                     │ Export      │                            │
│                     │ Service     │                            │
│                     │ (Python)    │                            │
│                     │   :8001     │                            │
│                     └─────────────┘                            │
└─────────────────────────────────────────────────────────────────┘
```

## 技术栈

### 前端 (frontend/)
| 技术 | 版本 | 用途 |
|------|------|------|
| [Vue 3](https://vuejs.org/) | ^3.5.27 | 渐进式前端框架 |
| [TypeScript](https://www.typescriptlang.org/) | ~5.9.3 | 类型安全开发 |
| [Vite](https://vitejs.dev/) | ^7.2.4 | 构建工具 |
| [TipTap](https://tiptap.dev/) | ^3.19.0 | 无头富文本编辑器 |
| [Pinia](https://pinia.vuejs.org/) | ^3.0.4 | 状态管理 |
| [Vue Router](https://router.vuejs.org/) | ^4 | 路由管理 |
| [Tailwind CSS](https://tailwindcss.com/) | ^4.1.18 | 原子化 CSS 框架 |
| [ECharts](https://echarts.apache.org/) | ^6.0.0 | 数据可视化 |
| [Axios](https://axios-http.com/) | ^1.13.4 | HTTP 客户端 |
| [Vitest](https://vitest.dev/) | ^4.0.18 | 单元测试框架 |

### 后端 (backend/)
| 技术 | 版本 | 用途 |
|------|------|------|
| [Bun](https://bun.sh/) | ^1.0 | JavaScript 运行时 |
| [Elysia.js](https://elysiajs.com/) | ^1.4.22 | 高性能 HTTP 框架 |
| [TypeScript](https://www.typescriptlang.org/) | ^5 | 类型安全开发 |
| [Prisma ORM](https://www.prisma.io/) | ^7.3.0 | 数据库访问层 |
| [PostgreSQL](https://www.postgresql.org/) | 16 | 关系型数据库 |
| [Zod](https://zod.dev/) | ^4.3.6 | 运行时类型校验 |
| [JWT](https://jwt.io/) | @elysiajs/jwt | 身份认证 |
| [lru-cache](https://www.npmjs.com/package/lru-cache) | ^11.2.5 | 内存缓存 |

### 导出服务 (export-service/)
| 技术 | 版本 | 用途 |
|------|------|------|
| [Python](https://www.python.org/) | 3.11 | 编程语言 |
| [FastAPI](https://fastapi.tiangolo.com/) | 0.115.0 | Web 框架 |
| [python-docx](https://python-docx.readthedocs.io/) | 1.1.2 | Word 文档生成 |
| [Uvicorn](https://www.uvicorn.org/) | 0.32.0 | ASGI 服务器 |
| [Pydantic](https://docs.pydantic.dev/) | 2.9.0 | 数据验证 |

## 项目结构

```
teaching-plan-system/
├── .ai/                        # AI 开发配置和流程文档
│   └── INSTRUCTIONS.md         # 详细的 Superpowers 开发流程
├── .codex/                     # OpenSpec 技能配置
│   └── skills/                 # 自定义技能定义
├── backend/                    # Elysia.js 后端服务
│   ├── src/
│   │   ├── index.ts            # 服务入口
│   │   ├── lib/
│   │   │   ├── prisma.ts       # Prisma 客户端
│   │   │   └── auth.ts         # 认证工具
│   │   ├── middleware/
│   │   │   └── auth.ts         # JWT 认证中间件
│   │   ├── routes/             # API 路由
│   │   │   ├── auth.ts         # 认证相关接口
│   │   │   ├── teaching-plans.ts  # 教案 CRUD
│   │   │   ├── plan-templates.ts  # 模板管理
│   │   │   ├── export.ts       # 导出接口
│   │   │   └── analytics.ts    # 数据分析接口
│   │   ├── utils/
│   │   │   └── quality.ts      # 质量评分算法
│   │   └── test-utils/         # 测试工具
│   ├── prisma/
│   │   ├── schema.prisma       # 数据库模型定义
│   │   └── migrations/         # 数据库迁移文件
│   ├── package.json            # 依赖配置
│   ├── tsconfig.json           # TypeScript 配置
│   └── Dockerfile              # 容器构建配置
├── frontend/                   # Vue 3 前端应用
│   ├── src/
│   │   ├── main.ts             # 应用入口
│   │   ├── App.vue             # 根组件
│   │   ├── router/
│   │   │   └── index.ts        # 路由配置
│   │   ├── stores/             # Pinia 状态管理
│   │   │   ├── auth.ts         # 认证状态
│   │   │   ├── plan.ts         # 教案状态
│   │   │   ├── planTemplate.ts # 模板状态
│   │   │   └── analytics.ts    # 分析数据状态
│   │   ├── api/                # API 客户端
│   │   │   └── analytics.ts
│   │   ├── views/              # 页面视图
│   │   │   ├── LoginView.vue   # 登录页
│   │   │   ├── HomeView.vue    # 首页/教案列表
│   │   │   ├── EditorView.vue  # 教案编辑器
│   │   │   └── AnalyticsView.vue  # 数据分析
│   │   └── components/         # 可复用组件
│   │       ├── TipTapEditor.vue    # 富文本编辑器
│   │       ├── editor-slash/       # Slash 菜单
│   │       ├── editor-nodes/       # 自定义节点
│   │       └── analytics/          # 图表组件
│   ├── package.json            # 依赖配置
│   ├── tsconfig.json           # TypeScript 配置
│   ├── vite.config.ts          # Vite 构建配置
│   ├── vitest.config.ts        # 测试配置
│   └── Dockerfile              # 容器构建配置
├── export-service/             # Python 导出服务
│   ├── main.py                 # FastAPI 应用
│   ├── requirements.txt        # Python 依赖
│   └── Dockerfile              # 容器构建配置
├── docs/                       # 项目文档
│   ├── design/                 # 设计文档
│   ├── plans/                  # 实施计划
│   └── review/                 # 代码审查记录
├── memory/                     # 开发记忆/日志
├── openspec/                   # OpenSpec 配置
│   └── config.yaml
├── docker-compose.yml          # 本地开发编排
├── PROJECT_SUMMARY.md          # 项目总结
├── README.md                   # 项目说明
└── AGENTS.md                   # 本文档
```

## 快速开始

### 环境要求
- [Docker](https://www.docker.com/) 20.10+
- [Docker Compose](https://docs.docker.com/compose/) 2.0+

### 启动开发环境

```bash
# 1. 启动所有服务
docker-compose up -d

# 2. 初始化数据库（首次运行）
docker-compose exec backend bun run db:migrate
docker-compose exec backend bun run db:seed

# 3. 访问服务
# 前端界面: http://localhost:5173
# 后端 API: http://localhost:3000
# 导出服务: http://localhost:8001
# 数据库:   localhost:5433
```

### 默认账号
- **管理员**: `admin` / `admin123`
- **教师**: `teacher1` / `teacher123`

## 常用命令

### 后端命令 (在 backend/ 目录执行)

```bash
# 开发模式（热重载）
bun dev

# 运行测试
bun test
bun test:watch

# 数据库操作
bun run db:generate    # 生成 Prisma Client
bun run db:migrate     # 执行数据库迁移
bun run db:push        # 推送模型变更
bun run db:studio      # 打开 Prisma Studio
bun run db:seed        # 导入种子数据
```

### 前端命令 (在 frontend/ 目录执行)

```bash
# 开发模式
bun dev

# 生产构建
bun run build

# 预览生产构建
bun run preview

# 运行测试
bun test
bun run test:watch
bun run test:coverage
```

### Docker 命令

```bash
# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f [service]

# 重启服务
docker-compose restart [service]

# 停止所有服务
docker-compose down

# 完全重置（包括数据卷）
docker-compose down -v
```

## 开发规范

### 开发流程

本项目遵循 **Superpowers + Coding Agent** 方法论，核心原则：

1. **测试先行 (TDD)**: RED → GREEN → REFACTOR
2. **系统调试**: 根因调查 → 模式分析 → 假设验证 → 实施修复
3. **验证前置**: 任何声明必须有证据支撑
4. **代码审查**: 强制代码审查流程

详细流程参见 `.ai/INSTRUCTIONS.md`

### Git 提交规范

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Type 类型**:
- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档更新
- `style`: 代码格式（不影响功能）
- `refactor`: 代码重构
- `test`: 测试相关
- `chore`: 构建/工具相关

**示例**:
```
feat(editor): add timeline block node

- Implement lessonTimeline node type
- Add slash menu integration
- Include serialization support

Closes #123
```

### TypeScript 代码规范

- **严格模式**: 启用所有严格类型检查选项
- **显式类型**: 函数参数和返回值必须显式声明类型
- **避免 any**: 禁止使用 `any` 类型，使用 `unknown` 配合类型守卫
- **命名规范**:
  - 组件名: PascalCase (如 `TipTapEditor.vue`)
  - 工具函数: camelCase (如 `calculateQuality()`)
  - 类型/接口: PascalCase (如 `TeachingPlanData`)
  - 常量: SCREAMING_SNAKE_CASE

### Vue 3 代码规范

- **组合式 API**: 使用 `<script setup>` 语法
- **Props 定义**: 使用显式类型定义
- **事件命名**: 使用 kebab-case (如 `@update:model`)
- **样式**: 优先使用 Tailwind CSS，复杂样式使用 scoped CSS

### 测试规范

- **测试文件命名**: `[filename].test.ts` 或 `[filename].spec.ts`
- **测试位置**: 与源文件同目录或 `__tests__/` 子目录
- **覆盖率要求**: 核心逻辑必须达到 80%+ 覆盖率

**后端测试示例**:
```typescript
import { describe, expect, test } from 'bun:test'

describe('calculatePlanQuality', () => {
  test('should return perfect score for complete plan', () => {
    const plan = createCompletePlan()
    const score = calculatePlanQuality(plan)
    expect(score).toBe(100)
  })
})
```

**前端测试示例**:
```typescript
import { describe, test, expect } from 'vitest'
import { mount } from '@vue/test-utils'

describe('QualityChart', () => {
  test('renders chart with correct data', () => {
    const wrapper = mount(QualityChart, {
      props: { data: mockQualityData }
    })
    expect(wrapper.find('.chart-container').exists()).toBe(true)
  })
})
```

## 数据模型

### 核心实体 (Prisma Schema)

```prisma
// 用户
model User {
  id            String   @id @default(uuid())
  username      String   @unique
  email         String   @unique
  password      String   // bcrypt 哈希
  role          UserRole @default(TEACHER)  // ADMIN | TEACHER
  department    String?
  teachingPlans TeachingPlan[]
  planTemplates PlanTemplate[]
}

// 教案
model TeachingPlan {
  id            String             @id @default(uuid())
  title         String
  courseName    String
  className     String
  duration      Int                @default(45)
  objectives    String             @db.Text  // HTML 内容
  keyPoints     String             @db.Text
  process       String             @db.Text
  blackboard    String?            @db.Text
  reflection    String?            @db.Text
  methods       String?            @db.Text
  resources     String?            @db.Text
  htmlContent   String             @db.Text  // 完整 HTML
  contentJson   Json?                        // TipTap JSON
  status        TeachingPlanStatus @default(DRAFT)
  teacherId     String
  teacher       User               @relation(fields: [teacherId], references: [id])
  createdAt     DateTime           @default(now())
  updatedAt     DateTime           @updatedAt
}

// 教案模板
model PlanTemplate {
  id            String   @id @default(uuid())
  title         String
  courseName    String
  className     String
  duration      Int      @default(45)
  objectives    String   @db.Text
  keyPoints     String   @db.Text
  process       String   @db.Text
  blackboard    String?  @db.Text
  reflection    String?  @db.Text
  methods       String?  @db.Text
  resources     String?  @db.Text
  htmlContent   String   @db.Text
  contentJson   Json?
  tags          String[] @default([])
  teacherId     String
  teacher       User     @relation(fields: [teacherId], references: [id])
  createdAt     DateTime @default(now())
  updatedAt     DateTime @updatedAt
}
```

## API 设计

### 认证接口
```
POST   /auth/register       # 用户注册
POST   /auth/login          # 用户登录
GET    /auth/me             # 获取当前用户信息
```

### 教案接口
```
GET    /teaching-plans              # 获取教案列表（支持分页、搜索）
POST   /teaching-plans              # 创建教案
GET    /teaching-plans/:id          # 获取教案详情
PUT    /teaching-plans/:id          # 更新教案
DELETE /teaching-plans/:id          # 删除教案
POST   /teaching-plans/:id/duplicate # 复制教案
```

### 模板接口
```
GET    /plan-templates        # 获取模板列表
POST   /plan-templates        # 创建模板
GET    /plan-templates/:id    # 获取模板详情
PUT    /plan-templates/:id    # 更新模板
DELETE /plan-templates/:id    # 删除模板
```

### 导出接口
```
POST   /export/preview       # 获取导出预览
POST   /export/word          # 导出为 Word
POST   /export/excel         # 导出为 Excel
POST   /export/pdf           # 导出为 PDF
```

### 分析接口
```
GET    /analytics/workload   # 工作量统计
GET    /analytics/execution  # 执行分析
GET    /analytics/quality    # 质量评分
GET    /analytics/trends     # 趋势分析
```

## 安全注意事项

### 认证与授权
- 所有 API 路由（除登录/注册外）需要 JWT 认证
- JWT Token 在响应头 `Authorization: Bearer <token>` 中传递
- Token 有效期和密钥通过环境变量配置
- 密码使用 bcrypt 哈希存储

### 环境变量
```bash
# 后端 (.env)
DATABASE_URL=postgresql://postgres:postgres@postgres:5432/teaching_plan_system
JWT_SECRET=your-secret-key-change-in-production
PORT=3000
EXPORT_SERVICE_URL=http://export-service:8001

# 前端 (.env)
VITE_API_BASE=/api
```

### 数据库安全
- 生产环境使用强密码
- 数据库端口不暴露到公网（仅内部容器访问）
- 定期备份数据卷

### 输入验证
- 所有用户输入使用 Zod 进行运行时验证
- 防止 SQL 注入（使用 Prisma ORM 参数化查询）
- 防止 XSS（TipTap 内容自动转义）

## 性能优化

### 已实施的优化
- **Code Splitting**: AnalyticsView 从 1.1MB → 3.65kB (99.7%↓)
- **LRU 缓存**: 5分钟 TTL 减少数据库查询，API 响应提升 80%
- **懒加载**: ECharts 按需加载
- **首屏优化**: ~1.2MB → ~135kB (88%↓)

### 性能监控
- 后端 API 响应时间监控
- 前端首屏加载时间追踪
- 内存使用情况监控

## 故障排查

### 常见问题

**数据库连接失败**:
```bash
# 检查 PostgreSQL 健康状态
docker-compose logs postgres
# 确认数据库已初始化
docker-compose exec backend bun run db:migrate
```

**前端热重载失效**:
```bash
# 重启前端容器
docker-compose restart frontend
```

**类型错误**:
```bash
# 重新生成 Prisma Client
cd backend && bun run db:generate
# 检查 TypeScript 类型
cd frontend && npx vue-tsc --noEmit
```

## 前端设计开发工作流

本项目采用三位一体的前端开发工作流，将设计规范、设计审计与行为约束整合为统一的开发节奏。

### 工作流概述

三位一体的核心思想：**design.md 定义规范，impeccable 强制执行，Matt Pocock skills 约束行为**。

```
teach → shape → craft → audit → polish
  ↑_________________________________↓
```

- **design.md**（[`DESIGN.md`](./DESIGN.md)）是设计规范的唯一事实来源，包含颜色、字体、间距、组件 primitives 等 token 定义。它回答"设计应该长什么样"。
- **impeccable**（[`frontend/.impeccable/config.json`](./frontend/.impeccable/config.json)）是设计审计工具，扫描代码中的反模式（如纯黑纯白、灰底彩色文字、过度圆角等）。它回答"代码是否符合设计规范"。
- **Matt Pocock skills**（见 [`docs/adr/ADR-001-matt-pocock-skills-integration.md`](./docs/adr/ADR-001-matt-pocock-skills-integration.md)）是行为层 guardrails，防止 AI 编程助手在实现过程中出现四种典型失败：stub filling（留空占位）、wrong abstractions（过度抽象）、yak shaving（剪牦牛毛）、giving up（中途放弃）。它们回答"如何正确地把设计实现出来"。

三者相互独立又彼此配合：design.md 提供标准，impeccable 做静态检查，Matt Pocock skills 在执行阶段提供行为纪律。

### design-md 工作流（设计规范）

在 `frontend/package.json` 中已预置以下脚本：

```bash
#  lint DESIGN.md 语法与 token 一致性
npm run design:teach    # npx design.md lint ../DESIGN.md

#  生成设计 spec 摘要
npm run design:shape    # npx design.md spec

#  导出 Tailwind CSS 变量到项目
npm run design:craft    # npx design.md export --format tailwind ../DESIGN.md

#  一键执行全部设计流程
npm run design:all      # 依次执行 teach → audit → polish
```

**何时使用**：
- 开始任何 UI 工作之前，先运行 `npm run design:shape` 确认当前 DESIGN.md 状态
- 修改颜色、字体、间距等 token 后，运行 `npm run design:craft` 同步到 Tailwind 配置
- 新建页面或组件前，查阅 [`DESIGN.md`](./DESIGN.md) 中的组件 primitives（button、card、input、dialog 等）
- 需要理解产品调性时，阅读 [`PRODUCT.md`](./PRODUCT.md) 的品牌关键词与设计原则
- 遇到领域术语歧义时，查阅 [`CONTEXT.md`](./CONTEXT.md) 的领域词汇表

**输出物**：
- `DESIGN.md` 更新后的 token 定义
- 同步到 Tailwind CSS 的 CSS 变量（如 `--color-primary-500`、`--shadow-warm` 等）

### impeccable 工作流（设计审计）

impeccable 扫描源码中的视觉反模式，确保实现与设计规范一致。

```bash
# 检测反模式（在 frontend/ 目录执行）
bunx impeccable detect src/

# 或运行 package.json 中的快捷命令
npm run design:audit    # npx impeccable detect src/

# 安装 impeccable 推荐的 skills 作为设计 guardrails
npm run design:fix      # npx impeccable skills install
```

**检测规则**（部分）：
- `pure-black-white` — 禁止在 UI 中使用纯黑（`#000000`）或纯白（`#ffffff`），应使用 `neutral-900` 或 `warm-white`
- `gray-on-color` — 禁止在彩色背景上使用灰色文字，应使用与背景同色相的深色文字
- `overused-font` — 禁止滥用特殊字体，正文必须回退到 `Inter` / `Noto Sans SC`
- `bounce-easing` — 检测不恰当的弹跳缓动，确保动画使用 `cubic-bezier(0.4, 0, 0.2, 1)` 等规范缓动
- `overused-radius` — 禁止过度圆角，按钮应保持 4px，卡片 8px，避免全圆角按钮破坏专业感

**何时使用**：
- 完成 UI 实现后、提交代码前，必须运行 `bunx impeccable detect src/`
- 发现反模式时，优先使用 `DESIGN.md` 中的 token 手动修复；复杂场景可运行 `npm run design:fix`
- 配置调整见 [`frontend/.impeccable/config.json`](./frontend/.impeccable/config.json)

### Matt Pocock Skills 工作流（行为约束）

Matt Pocock skills 是轻量级行为 guardrails（每个约 100 行），在项目已有 ECC skills 和 OpenCode superpowers 基础上，补充 AI 执行纪律。

**六个核心技能及触发时机**：

| 技能 | 触发时机 | 解决什么问题 |
|------|----------|-------------|
| `mattpocock-tdd` | 编写新功能之前 | 禁止 stub filling，强制 RED → GREEN → REFACTOR，垂直切片而非水平切片 |
| `mattpocock-diagnose` | 遇到 bug 时 | 防止 yak shaving，强制根因分析 → 假设验证 → 定点修复 |
| `mattpocock-grill-me` | 提交代码前 | 防止 giving up，强制 AI 自我审查代码质量，找出隐藏问题 |
| `mattpocock-grill-with-docs` | 审查 API / 组件契约时 | 防止接口定义模糊，强制对照文档验证实现一致性 |
| `mattpocock-architecture` | 新增模块或重构时 | 防止 wrong abstractions，强制深度模块思考（deep modules） |
| `mattpocock-zoom-out` | 评审 PR 或大规模重构时 | 防止陷入细节，强制先回顾整体目标再动手 |

**与现有技能的共存策略**：
- **ECC skills**（如 `frontend-patterns`、`docker-patterns`、`security-review`）仍负责领域知识——告诉你 Vue 3 或 Docker 的 best practices
- **OpenCode superpowers**（如 `brainstorming`、`test-driven-development`）仍负责工作流编排—— feature 开始前的脑暴、计划分解
- **Matt Pocock skills** 填补行为空白——确保 ECC 和 superpowers 的指令被正确执行，不走样

调用优先级：
1. OpenCode superpowers 作为工作流入口（如 `/superpowers/test-driven-development`）
2. Matt Pocock skills 作为实现阶段的行为约束（如 `mattpocock-tdd` 接管 RED/GREEN/REFACTOR 节奏）
3. ECC skills 作为领域知识库（如实现 Docker 配置时加载 `docker-patterns`）

### 完整工作流示例

以"新增一个数据分析图表组件（QualityChart）"为例：

**Step 1 — 行为约束启动**
调用 `mattpocock-tdd`，强制先写测试再实现。生成 `QualityChart.spec.ts`，定义 props 接口与渲染断言。

**Step 2 — 设计规范确认**
```bash
cd frontend
npm run design:shape
```
查阅 `DESIGN.md` 中图表相关 token：
- 语义色：`--color-success`（Emerald）、`--color-warning`（Amber）
- 卡片阴影：`--shadow-warm` 用于图表容器
- 字体：`--font-body` 用于标签，`--font-display` 用于标题

**Step 3 — 组件实现**
使用 Tailwind CSS + 设计 token 实现：
```vue
<template>
  <div class="bg-card rounded-lg shadow-warm p-6">
    <h3 class="font-display text-xl text-primary mb-4">教案质量评分</h3>
    <div ref="chartRef" class="h-64" />
  </div>
</template>
```

**Step 4 — 设计审计**
```bash
bunx impeccable detect src/components/analytics/
```
确保没有使用 `#000` 或 `#fff`，没有过度圆角，没有灰底彩色文字。

**Step 5 — 自我审查**
调用 `mattpocock-grill-me`，审查组件：
- Props 是否有完整类型定义？
- 是否处理了 loading / error 状态？
- 图表销毁时是否释放了 ECharts 实例？
- 颜色是否全部使用 token 而非硬编码？

**Step 6 — 提交**
```bash
git add src/components/analytics/QualityChart.vue
git commit -m "feat(analytics): add quality score chart component

- Use DESIGN.md tokens for colors and shadows
- Pass impeccable audit with zero violations
- Include unit tests with 85%+ coverage"
```

### 新项目复用指南

将本工作流迁移到新项目时，复制以下文件并安装对应工具：

**1. 复制文件**
```bash
# 设计系统配置
cp frontend/.impeccable/config.json    new-project/.impeccable/config.json

# 设计规范模板
cp DESIGN.md                           new-project/DESIGN.md

# 产品设计上下文
cp PRODUCT.md                          new-project/PRODUCT.md

# 领域语言文档
cp CONTEXT.md                          new-project/CONTEXT.md
```

**2. 添加 npm scripts**
在 `frontend/package.json` 的 `scripts` 段追加：
```json
{
  "design:teach": "npx design.md lint ../DESIGN.md",
  "design:shape": "npx design.md spec",
  "design:craft": "npx design.md export --format tailwind ../DESIGN.md",
  "design:audit": "npx impeccable detect src/",
  "design:polish": "npx impeccable skills check",
  "design:fix": "npx impeccable skills install",
  "design:all": "npm run design:teach && npm run design:audit && npm run design:polish"
}
```

**3. 安装依赖**
```bash
cd new-project/frontend
npm install -D @google/design.md impeccable
```

**4. 安装 Matt Pocock skills**
```bash
git clone https://github.com/mattpocock/skills.git /tmp/mattpocock-skills
cp -r /tmp/mattpocock-skills/skills/* ~/.claude/skills/
```

推荐的 6 个技能（按使用频率排序）：
1. `mattpocock-tdd` — 必备，所有功能开发前加载
2. `mattpocock-grill-me` — 必备，提交前加载
3. `mattpocock-diagnose` — 调试时加载
4. `mattpocock-architecture` — 新增模块时加载
5. `mattpocock-grill-with-docs` — 接口评审时加载
6. `mattpocock-zoom-out` — PR 评审时加载

**5. 安装 ECC 领域技能（按需）**
根据新项目技术栈，从 ECC skills 库中选择：
- Vue 3 项目：`frontend-patterns`、`frontend-design`
- React 项目：`frontend-patterns`、`remotion-video-creation`
- 全栈项目：`docker-patterns`、`backend-patterns`、`api-design`
- 需要数据库：`postgres-patterns`、`jpa-patterns`

**6. 首次初始化流程**
```bash
cd new-project/frontend
npm run design:craft    # 导出 Tailwind token
npm run design:audit    # 基线扫描，确认无既有反模式
```

至此，新项目的三位一体前端工作流就绪。每次功能开发遵循：启动行为约束 → 查阅设计规范 → 实现 → 审计 → 自我审查 → 提交的循环。

## 参考资料

- [项目 README](./README.md)
- [开发流程文档](./.ai/INSTRUCTIONS.md)
- [项目总结](./PROJECT_SUMMARY.md)
- [设计文档](./docs/design/)
- [实施计划](./docs/plans/)

---

*文档版本: v1.0*  
*最后更新: 2026-02-16*  
*语言: 中文 (项目主要使用中文注释和文档)*
