# Project Context

## Overview

教案管理系统 (Teaching Plan Management System) is a WYSIWYG editor-based platform for vocational college teachers to write, manage, and export teaching plans. It uses Vue 3 + TipTap on the frontend, Elysia.js + Prisma on the backend, and a Python FastAPI service for document export.

---

## Domain Glossary

### 教案 (Teaching Plan)
- **Definition**: A single lesson plan document containing objectives, process, blackboard design, and reflection. The core entity of the system.
- **Used in**: `TeachingPlan` model (legacy), `TeachingPlanLesson` model (new), `EditorView.vue`, `plan.ts` store
- **Related**: 课时教案, 教案本, 授课计划

### 课时 (Class Hour / Lesson)
- **Definition**: A single teaching session, typically 45 minutes. The atomic unit of instruction.
- **Used in**: `TeachingPlanLesson` model (field `duration` defaults to 45), `DeliveryPlanWeek` (field `hours`)
- **Related**: 教案, 周计划

### 教学目标 (Teaching Objectives)
- **Definition**: The learning goals students should achieve by the end of a lesson. Stored as HTML text.
- **Used in**: `TeachingPlan` model (field `objectives`), `TeachingPlanLesson` model (field `objectives`)
- **Related**: 重难点, 教学过程

### 重难点 (Key Points & Difficulties)
- **Definition**: The important concepts (重点) and challenging concepts (难点) of a lesson.
- **Used in**: `TeachingPlan` model (field `keyPoints`), `TeachingPlanLesson` model (fields `keyPoints`, `difficulty`)
- **Related**: 教学目标, 教学过程

### 教学过程 (Teaching Process)
- **Definition**: The step-by-step flow of classroom activities. Often structured with timeline or step cards in the editor.
- **Used in**: `TeachingPlan` model (field `process`), `TeachingPlanLesson` model (field `outline`)
- **Related**: 时间轴, 步骤卡

### 板书设计 (Blackboard Design)
- **Definition**: The planned layout of content on the classroom blackboard.
- **Used in**: `TeachingPlan` model (field `blackboard`)
- **Related**: 教学过程, 教学资源

### 教学反思 (Teaching Reflection)
- **Definition**: Post-lesson self-evaluation and improvement notes written by the teacher.
- **Used in**: `TeachingPlan` model (field `reflection`), `TeachingPlanLesson` model (field `reflection`)
- **Related**: 教案, 教学质量

### 教学方法 (Teaching Methods)
- **Definition**: The pedagogical approaches used (e.g., lecture, discussion, demonstration).
- **Used in**: `TeachingPlan` model (field `methods`), `TeachingPlanLesson` model (field `methods`)
- **Related**: 教学过程, 教学资源

### 教学资源 (Teaching Resources)
- **Definition**: Materials and aids used during instruction (e.g., slides, videos, handouts).
- **Used in**: `TeachingPlan` model (field `resources`), `TeachingPlanLesson` model (field `teachingAids`)
- **Related**: 课件, 教学方法

### 学期计划 (Semester Plan)
- **Definition**: A full-semester schedule of teaching goals and progress. Managed at the semester level.
- **Used in**: `Semester` model, `CourseStandard` model, `TeachingPlanBook` model
- **Related**: 周计划, 课程表, 课程开设

### 周计划 (Weekly Plan)
- **Definition**: Detailed teaching arrangements for a specific week.
- **Used in**: `DeliveryPlanWeek` model (field `weekNo`)
- **Related**: 学期计划, 授课计划, 课时

### 课程表 (Timetable)
- **Definition**: Visual schedule showing class time allocation across days and periods.
- **Used in**: `TeachingPlanLesson` model (fields `weekday`, `period`, `lessonDate`)
- **Related**: 学期计划, 周计划

### 课程标准 (Course Standard)
- **Definition**: The official curriculum standard document defining modules, topics, and recommended hours.
- **Used in**: `CourseStandard` model, `CourseStandardModule` model, `CourseStandardTopic` model
- **Related**: 授课计划, 课时教案, 追溯链接

### 授课计划 (Delivery Plan)
- **Definition**: A teacher's execution plan mapping course standards to weekly schedules.
- **Used in**: `DeliveryPlan` model, `DeliveryPlanWeek` model
- **Related**: 课程标准, 周计划, 教案本

### 教案本 (Teaching Plan Book)
- **Definition**: A collection of all lesson plans for a specific course offering in a semester.
- **Used in**: `TeachingPlanBook` model
- **Related**: 课时教案, 课程开设, 学期

### 课时教案 (Teaching Plan Lesson)
- **Definition**: An individual lesson plan within a teaching plan book. The modern replacement for the legacy `TeachingPlan`.
- **Used in**: `TeachingPlanLesson` model
- **Related**: 教案本, 授课计划, 周计划

### 课程 (Course)
- **Definition**: A subject or discipline defined at the institutional level (code, name, credits, hours).
- **Used in**: `Course` model
- **Related**: 课程开设, 课程标准

### 课程开设 (Course Offering)
- **Definition**: A specific instance of a course taught by a teacher to a class in a semester.
- **Used in**: `CourseOffering` model
- **Related**: 课程, 学期, 教案本, 课件

### 课件 (Courseware)
- **Definition**: Digital teaching materials (slides, documents, videos) uploaded and linked to lessons.
- **Used in**: `CoursewareAsset` model
- **Related**: 教学资源, 课时教案, 课程开设

### 模板 (Template)
- **Definition**: Reusable document structure with predefined fields. Scoped to organization or personal.
- **Used in**: `TemplateDefinition` model, `TemplateVersion` model, `PlanTemplate` model (legacy)
- **Related**: 教案, 课程标准, 授课计划

### 追溯链接 (Trace Link)
- **Definition**: A directed relationship between academic documents (e.g., standard -> delivery plan -> lesson -> courseware).
- **Used in**: `TraceLink` model
- **Related**: 课程标准, 授课计划, 课时教案

### 思政元素 (Ideological Elements)
- **Definition**: Elements of ideological and political education integrated into course content.
- **Used in**: `CourseStandardTopic` model, `TeachingPlanLesson` model, `DeliveryPlanWeek` model, `CoursewareAsset` model
- **Related**: 课程主题, 课时教案

### 教学模块 (Teaching Module)
- **Definition**: A major subdivision of a course standard containing multiple topics.
- **Used in**: `CourseStandardModule` model
- **Related**: 课程标准, 教学主题

### 教学主题 (Teaching Topic)
- **Definition**: A specific topic within a module, with recommended hours and ideological elements.
- **Used in**: `CourseStandardTopic` model
- **Related**: 教学模块, 课程标准, 思政元素

---

## Technical Glossary

### TipTap / ProseMirror
- **Definition**: A headless WYSIWYG editor framework. ProseMirror is the underlying document model; TipTap provides Vue-friendly wrappers.
- **Used in**: `TipTapEditor.vue`, `editor-nodes/`, `editor-slash/`
- **Related**: 时间轴, 步骤卡, 三栏块

### Pinia
- **Definition**: Vue 3's official state management library. Replaces Vuex with a simpler API.
- **Used in**: `stores/auth.ts`, `stores/plan.ts`, `stores/planTemplate.ts`, `stores/analytics.ts`
- **Related**: Vue 3, Composition API

### ECharts
- **Definition**: Apache's JavaScript data visualization library. Used for workload, execution, quality, and trend charts.
- **Used in**: `components/analytics/`, `AnalyticsView.vue`
- **Related**: 数据分析, 懒加载

### Tailwind CSS
- **Definition**: A utility-first CSS framework. This project uses v4 with CSS variable-based design tokens.
- **Used in**: All `.vue` components, `DESIGN.md`
- **Related**: 设计 Token, 原子化 CSS

### Elysia.js
- **Definition**: A high-performance TypeScript HTTP framework for Bun. Used for the backend API.
- **Used in**: `backend/src/index.ts`, `backend/src/routes/`
- **Related**: Bun, JWT, Zod

### Prisma ORM
- **Definition**: A type-safe database toolkit. Generates TypeScript client from `schema.prisma`.
- **Used in**: `backend/prisma/schema.prisma`, `backend/src/lib/prisma.ts`
- **Related**: PostgreSQL, 数据库迁移

### Zod
- **Definition**: A TypeScript-first schema validation library. Used for runtime API input validation.
- **Used in**: Backend routes
- **Related**: TypeScript, Elysia.js

### JWT (JSON Web Token)
- **Definition**: A compact token format for stateless authentication. Stored in `Authorization: Bearer <token>` header.
- **Used in**: `backend/src/middleware/auth.ts`, `backend/src/lib/auth.ts`
- **Related**: 用户认证, UserRole

### LRU Cache
- **Definition**: A least-recently-used in-memory cache with TTL. Improves API response time by 80%.
- **Used in**: Backend analytics routes
- **Related**: 性能优化, 数据分析

### Code Splitting
- **Definition**: A bundler technique to split code into separate chunks loaded on demand. Reduced AnalyticsView from 1.1MB to 3.65kB.
- **Used in**: `frontend/src/router/index.ts`
- **Related**: 懒加载, Vite

### Vue Composition API
- **Definition**: Vue 3's function-based API for organizing component logic. Used with `<script setup>` syntax.
- **Used in**: All `.vue` files
- **Related**: Pinia, 响应式系统

### Slash Menu
- **Definition**: An inline command palette triggered by typing `/` in the editor. Provides quick insertion of custom blocks.
- **Used in**: `components/editor-slash/TeachingSlashMenu.vue`, `components/editor-slash/slashItems.ts`
- **Related**: TipTap, 时间轴, 步骤卡, 三栏块

### Docker Compose
- **Definition**: A tool for defining and running multi-container applications. Orchestrates frontend, backend, postgres, and export-service.
- **Used in**: `docker-compose.yml`, `docker-compose.prod.yml`
- **Related**: 容器化, 生产部署

### OKLCH
- **Definition**: A perceptually uniform color space used for design tokens. Enables predictable dark mode derivation.
- **Used in**: `DESIGN.md` color definitions
- **Related**: 设计 Token, 暗色模式

### 设计 Token (Design Token)
- **Definition**: Named values for colors, typography, spacing, and shadows. Stored as CSS variables.
- **Used in**: `DESIGN.md`, all UI components
- **Related**: Tailwind CSS, OKLCH, 暗色模式

### 原子化 CSS (Atomic CSS)
- **Definition**: A CSS methodology where each class applies a single style property (e.g., `flex`, `p-4`, `text-primary-600`).
- **Used in**: All frontend components via Tailwind CSS
- **Related**: Tailwind CSS, 设计 Token

### 暗色模式 (Dark Mode)
- **Definition**: A pre-defined color inversion scheme. Tokens are prepared but not yet fully enabled across the UI.
- **Used in**: `DESIGN.md` dark section
- **Related**: OKLCH, 设计 Token, 无障碍

### 无障碍 (Accessibility / a11y)
- **Definition**: Design practices ensuring the UI is usable by people with disabilities. Includes focus states, keyboard navigation, and screen reader support.
- **Used in**: `DESIGN.md`, all interactive components
- **Related**: WCAG, 焦点状态, 键盘导航

---

## Component Naming Conventions

### Vue Components
- **PascalCase with `.vue` suffix**: `TipTapEditor.vue`, `TeachingSlashMenu.vue`
- **View suffix for pages**: `HomeView.vue`, `EditorView.vue`, `AnalyticsView.vue`
- **Chart suffix for ECharts wrappers**: `WorkloadChart.vue`, `QualityChart.vue`

### TypeScript Functions
- **camelCase**: `calculatePlanQuality()`, `useAuthStore()`
- **Composable prefix `use`**: `useAuthStore`, `usePlanStore`

### Types and Interfaces
- **PascalCase**: `TeachingPlanData`, `UserRole`, `TeachingPlanStatus`

### Stores (Pinia)
- **Named after domain**: `auth.ts`, `plan.ts`, `planTemplate.ts`, `analytics.ts`

### Editor Custom Nodes
- **camelCase `.ts`**: `lessonTimeline.ts`, `activityStepCard.ts`, `goalActivityAssessmentGrid.ts`

---

## Abbreviations and Acronyms

| Abbreviation | Full Form | Context |
|--------------|-----------|---------|
| WYSIWYG | What You See Is What You Get | Editor mode (TipTap) |
| API | Application Programming Interface | Backend REST endpoints |
| JWT | JSON Web Token | Authentication mechanism |
| HTML | HyperText Markup Language | Content storage format |
| CSS | Cascading Style Sheets | Styling |
| ORM | Object-Relational Mapping | Prisma |
| SQL | Structured Query Language | PostgreSQL queries |
| CJK | Chinese, Japanese, Korean | Typography coverage (Noto fonts) |
| WCAG | Web Content Accessibility Guidelines | Accessibility compliance |
| TDD | Test-Driven Development | Development methodology |
| ADR | Architecture Decision Record | Stored in `docs/adr/` |
| CRUD | Create, Read, Update, Delete | Standard data operations |
| PDF | Portable Document Format | Export format |
| SVG | Scalable Vector Graphics | Icons and textures |
| UI | User Interface | Frontend components |
| UX | User Experience | Design and interaction |
| OKLCH | Oklab Lightness, Chroma, Hue | Color space |
| a11y | Accessibility (a + 11 letters + y) | Accessibility shorthand |
| HMR | Hot Module Replacement | Development feature |
| TTL | Time To Live | Cache expiration |
