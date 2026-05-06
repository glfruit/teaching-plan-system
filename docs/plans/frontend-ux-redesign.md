# 前端 UX 简化改造方案

> **目标**：保留后端数据结构不变，把前端"创建教案"流程从 5+ 点击/3 页面缩减到 ~2 点击/1 页面，隐藏 CourseOffering 等专业概念。

---

## 1. 改造目标

当前用户要完成"写一份教案"需要：首页弹 3 步向导（选课→选学期→填班级）→ 跳编辑器 → 手动填标题 → 保存。涉及 Course、CourseOffering、TeachingPlan 三个实体概念，普通教师不需要知道这些。

改造后：课程列表 → 点"新建教案"→ 直接进入编辑器（课程/学期/班级在编辑器顶部快速选择器里自动处理）。用户只感知到"课程"和"教案"两个概念。

---

## 2. 当前痛点

| 痛点 | 具体表现 | 影响 |
|------|---------|------|
| 首页职责过多 | HomeView 同时做列表、筛选、批量操作、导出预检、创建入口、服务健康检查 | 页面加载慢，认知负担重 |
| 创建流程割裂 | 3 步弹窗 CourseOfferingSelectDialog → 编辑器 → 保存才创建 TeachingPlan | 用户不知道自己在哪一步 |
| 编辑器超载 | 8 个弹窗/覆盖层 + 模板工作台 + 时间轴工具箱 + 4 个编辑 tab | 首屏加载慢，操作密度极高 |
| 概念暴露过多 | CourseOffering、CourseStandard、DeliveryPlan 等概念全部暴露给用户 | 学习成本高 |
| 导航过重 | 主导航 4 项（首页/分析/工作台/管理），工作台 7 个 tab | 用户迷失方向 |
| 无全局布局壳 | 每个页面自己拼 NavBar，没有 AppLayout | 布局不一致风险 |

---

## 3. 页面改造方案

### 3.1 HomeView → CourseView（课程列表页）

**当前结构**：
```
HomeView
├── NavBar（全局）
├── 统计卡片（4 个）
├── 搜索/筛选栏
├── 批量操作栏
├── 教案表格（分页）
├── 导出预检弹窗
└── CourseOfferingSelectDialog（3 步向导）
```

**目标结构**：
```
CourseView（原 HomeView 重构）
├── AppLayout
│   ├── Sidebar（新增，可折叠）
│   │   ├── 课程列表（默认展开）
│   │   ├── 数据分析（链接）
│   │   └── 管理中心（admin only）
│   └── 主内容区
│       ├── 页头：搜索框 + "+ 新建课程"按钮
│       └── 课程卡片网格
│           └── CourseCard（新增）
│               ├── 课程名称 + 学期
│               ├── 教案数量统计
│               ├── 最近编辑时间
│               ├── "新建教案"按钮（主要 CTA）
│               └── "查看教案"链接
```

**具体改动**：
- **删除** CourseOfferingSelectDialog 的 3 步弹窗流程
- **删除** 教案表格、批量操作栏、导出预检弹窗
- **新增** CourseCard 组件，展示课程维度信息
- **新建教案**：点击 CourseCard 上的"新建教案"→ 直接跳 `/editor?courseId=xxx`，无需弹窗
- **查看教案**：点击后进入该课程下的教案列表（可以用新组件或弹窗）

**路由变化**：
- `/` → CourseView（不变，内容变了）
- 新增可选：`/course/:courseId/plans` → 该课程下的教案列表

### 3.2 EditorView 瘦身

**当前结构**（约 6400 行）：
```
EditorView
├── Sticky Header（10 个按钮）
│   ├── 返回、标题、状态
│   ├── 专注模式、模板库开关
│   ├── 导出 Word、发布、草稿箱、快捷键、保存
│   └── 移动端更多操作
├── 编写助手区
├── 编辑导航（4 tab 按钮）
├── 模板工作台（侧面板）
├── 8 个弹窗/覆盖层
│   ├── 编写进度弹窗
│   ├── 快捷键弹窗
│   ├── 章节大纲弹窗
│   ├── 时间轴预览弹窗
│   ├── 模板编辑弹窗
│   ├── 移动端操作抽屉
│   ├── 本地草稿箱弹窗
│   └── 导入草稿预览弹窗
└── 主编辑区（4 tab）
    ├── basic：基本信息 + 单次课链路映证
    ├── design：教学目标 + 重点难点
    ├── process：教学过程 + 时间轴草案工具箱
    └── review：板书设计 + 教学反思
```

**目标结构**：
```
EditorView（瘦身版）
├── 顶部工具栏（精简）
│   ├── 返回按钮
│   ├── 课程/学期/班级 快速选择器（新增，替代弹窗）
│   ├── 标题输入框（inline 编辑）
│   ├── 状态徽标
│   └── 工具栏下拉菜单（MoreMenu 新增）
│       ├── 导出 Word
│       ├── 发布/取消发布
│       ├── 另存为模板
│       ├── 套用模板
│       ├── 草稿箱
│       └── 快捷键
├── 编辑导航（4 tab 不变）
└── 主编辑区（4 tab 不变）
    ├── basic：基本信息表单（不变）
    ├── design：教学目标 + 重点难点（不变）
    ├── process：
    │   ├── 教学过程编辑器（不变）
    │   └── 时间轴工具箱（默认折叠，点击展开）
    └── review：板书 + 反思（不变）
```

**具体改动**：
- **合并到下拉菜单**：导出、发布、草稿箱、快捷键、另存为模板 → 统一收入 `MoreMenu` 组件
- **删除侧面板**：模板工作台从侧面板变成下拉菜单项（点击弹出模板选择/套用弹窗）
- **时间轴工具箱**：默认折叠为一行"展开时间轴工具箱"按钮，点击展开完整工具
- **新增快速选择器**：课程/学期/班级做成编辑器顶部的 inline 下拉，替代 CourseOfferingSelectDialog
- **删除的弹窗**：编写进度弹窗（功能太少，不值得单独弹窗）、移动端操作抽屉（简化后按钮少了不需要）
- **保留的弹窗**：章节大纲、时间轴预览、模板编辑、导入预览

### 3.3 AcademicWorkbenchView 降级

**当前**：主导航第 3 项，7 个 tab 的大工作台

**目标**：
- **从主导航移除**：NavBar 不再显示"教学链路"入口
- **降级为子功能**：
  - 课程卡片上新增"课程工作台"链接
  - 教案编辑器的 MoreMenu 里新增"课程链路工具"链接
- **保留原有功能**：7 个 tab 不删不改，只是入口变了
- **路由不变**：`/workbench` 仍然可用，只是不在导航栏显示

### 3.4 导航重组

**当前 NavBar**：首页 | 数据分析 | 教学链路 | 管理中心 + 新建按钮 + 用户菜单

**目标 NavBar**：
```
NavBar
├── Logo + 应用名
├── 导航项（精简）
│   ├── 课程（原"首页"，图标改为课程图标）
│   ├── 分析（不变）
│   └── 管理（admin only，不变）
├── "+ 新建"按钮（下拉）
│   ├── 新建课程
│   └── （选择课程后）新建教案
└── 用户菜单（不变）
```

---

## 4. 组件拆分方案

### 4.1 新增组件

| 组件 | 文件路径 | 职责 |
|------|---------|------|
| `AppLayout.vue` | `components/layout/AppLayout.vue` | 全局布局壳（sidebar + 主内容区） |
| `Sidebar.vue` | `components/layout/Sidebar.vue` | 侧边栏导航 |
| `CourseCard.vue` | `components/course/CourseCard.vue` | 课程卡片（展示课程信息 + CTA 按钮） |
| `EditorMoreMenu.vue` | `components/editor/EditorMoreMenu.vue` | 编辑器工具栏下拉菜单 |
| `CourseSemesterClassBar.vue` | `components/editor/CourseSemesterClassBar.vue` | 编辑器顶部的课程/学期/班级快速选择器 |

### 4.2 修改组件

| 组件 | 文件路径 | 改动内容 |
|------|---------|---------|
| `HomeView.vue` | `views/HomeView.vue` | 重构为课程列表视图 |
| `EditorView.vue` | `views/EditorView.vue` | 瘦身：合并工具按钮到 MoreMenu，模板面板改为弹窗，时间轴默认折叠 |
| `NavBar.vue` | `components/layout/NavBar.vue` | 精简导航项，移除"教学链路"，修改"首页"为"课程" |
| `CourseOfferingSelectDialog.vue` | `components/CourseOfferingSelectDialog.vue` | 删除或降级为内部工具（不再作为主流程入口） |

### 4.3 删除组件

| 组件 | 文件路径 | 原因 |
|------|---------|------|
| 无 | - | 不删除任何组件，只隐藏/移动 |

---

## 5. 路由变化

### Before

| 路径 | 组件 | 导航可见 |
|------|------|---------|
| `/login` | LoginView | 否 |
| `/` | HomeView | 是（首页） |
| `/editor` | EditorView | 否 |
| `/editor/:id` | EditorView | 否 |
| `/analytics` | AnalyticsView | 是 |
| `/workbench` | AcademicWorkbenchView | 是（教学链路） |
| `/admin` | AdminCenterView | 是（管理中心） |

### After

| 路径 | 组件 | 导航可见 | 变化 |
|------|------|---------|------|
| `/login` | LoginView | 否 | 不变 |
| `/` | CourseView（原 HomeView） | 是（课程） | 内容重构 |
| `/course/:courseId` | CourseDetailView（新增可选） | 否 | 新增：课程详情+教案列表 |
| `/editor` | EditorView | 否 | 瘦身 |
| `/editor/:id` | EditorView | 否 | 瘦身 |
| `/analytics` | AnalyticsView | 是 | 不变 |
| `/workbench` | AcademicWorkbenchView | **否** | 从主导航隐藏 |
| `/admin` | AdminCenterView | 是 | 不变 |

---

## 6. 实施顺序

### Phase 1：后端适配（前置依赖）
> 不在本方案范围，但必须先做

- [ ] 添加 `POST /api/teaching-plans/quick-create` 接口
  - 接收 `courseId` + `semesterId` + `className` + `title`
  - 后端自动创建或匹配 CourseOffering
  - 返回新创建的 TeachingPlan ID
- [ ] 添加 `GET /api/courses` 接口（带教案统计信息）

### Phase 2：新增布局组件（无破坏性）
- [ ] 创建 `AppLayout.vue`
- [ ] 创建 `Sidebar.vue`
- [ ] 修改 `App.vue` 使用 AppLayout 包裹

### Phase 3：首页重构（核心改动）
- [ ] 创建 `CourseCard.vue`
- [ ] 重构 `HomeView.vue` → 课程列表
- [ ] 修改 `NavBar.vue` 导航项
- [ ] 添加快速创建教案的 API 调用

### Phase 4：编辑器瘦身（核心改动）
- [ ] 创建 `EditorMoreMenu.vue`
- [ ] 创建 `CourseSemesterClassBar.vue`
- [ ] 修改 `EditorView.vue`：
  - 合并工具按钮到 MoreMenu
  - 模板工作台改为弹窗触发
  - 时间轴工具箱默认折叠
  - 添加课程/学期/班级快速选择器

### Phase 5：工作台降级（收尾）
- [ ] 从 NavBar 移除"教学链路"导航项
- [ ] 在 CourseCard 添加"课程工作台"入口
- [ ] 在 EditorMoreMenu 添加"课程链路工具"入口

### Phase 6：验证
- [ ] TypeScript 类型检查通过
- [ ] 所有现有功能路径仍然可用
- [ ] 新建教案流程测试（2 步完成）
- [ ] 编辑器所有原有功能测试

---

## 7. 风险与回退

| 风险 | 影响 | 回退策略 |
|------|------|---------|
| 编辑器瘦身可能遗漏高频操作 | 用户找不到功能 | MoreMenu 保留所有原按钮，只是藏了一层；可随时恢复顶部按钮 |
| 首页重构导致教案列表访问路径变 | 老用户习惯被打破 | 保留 `/plans` 路由重定向到课程页，CourseCard 上"查看教案"明显 |
| Sidebar 新增组件与现有布局冲突 | 页面错乱 | Sidebar 默认折叠，不影响内容区宽度；可关闭 Sidebar 回到顶部导航模式 |
| 工作台从导航移除后难以找到 | 用户困惑 | 在课程详情页和编辑器里都放了入口；可通过 URL 直接访问 |
| CourseSemesterClassBar 需要后端配合 | 前端先做后端没接口 | 前端可以先 mock，后端接口就绪后替换 |

---

## 附录：设计 Token 参考

组件使用以下 design tokens：

```
课程卡片：bg-white rounded-lg shadow-[var(--shadow-md)] border border-[var(--border-light)]
主按钮：bg-[var(--color-primary-600)] text-white hover:bg-[var(--color-primary-700)]
次按钮：bg-[var(--color-primary-100)] text-[var(--color-primary-800)]
文字主色：text-[var(--text-primary)]
文字次色：text-[var(--text-secondary)]
卡片间距：p-[var(--space-6)]
圆角：rounded-[var(--radius-lg)]
```
