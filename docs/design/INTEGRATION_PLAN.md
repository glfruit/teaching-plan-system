# 前端设计技能整合方案：design-md + impeccable

## 概述

将两个强大的前端设计技能整合到教案管理系统的前端开发工作流中：

1. **design-md** (NousResearch/hermes-agent) - Google 的 DESIGN.md 规范，用于机器可读的设计 token
2. **impeccable** (pbakaus/impeccable) - 23 个命令的设计系统工具集，包含反模式和设计法则

## 当前设计现状

### 颜色系统
- **主色**：Slate green scale (#647269, #435549 等) - 教育/自然感
- **次色**：Slate (#64748b, #475569 等)
- **强调色**：Amber/Emerald (#d97706, #10b981)
- **语义色**：Success emerald, Warning amber, Error red

### 字体系统
- **展示/标题**：'Noto Serif SC', Georgia, serif
- **正文**：'Inter', 'Noto Sans SC', system-ui, sans-serif
- **代码**：'JetBrains Mono', monospace

### 设计特征
- 纸质感背景 (bg-cream: #f8fafc)
- 轻微圆角 (按钮 0.25rem, 卡片 0.5rem)
- 暖色调阴影 (shadow-warm)
- 编辑风格：衬线标题 + 无衬线正文

## 整合架构

```
┌─────────────────────────────────────────────────────────────┐
│                    设计规范层 (DESIGN.md)                      │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │   Colors     │  │  Typography  │  │    Components    │   │
│  │   (OKLCH)    │  │   (Token)    │  │   (Variants)     │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                 设计原则层 (impeccable)                        │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │  Anti-Pat.   │  │   Laws       │  │    Commands      │   │
│  │  (Don'ts)    │  │   (Do's)     │  │   (23 cmds)      │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                   项目上下文层 (PRODUCT.md)                     │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │    Users     │  │    Brand     │  │   Principles     │   │
│  │  (Teachers)  │  │   (Edu)      │  │   (Craft)        │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                   工作流命令层                                 │
│                                                             │
│   teach → shape → craft → audit → polish                   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## 整合工作流程

### Phase 1: 初始化 (teach)
```bash
/impeccable teach
```
- 收集项目上下文（用户、品牌、设计方向）
- 生成 PRODUCT.md
- 生成 DESIGN.md（基于现有设计系统）

### Phase 2: 设计规划 (shape)
```bash
/impeccable shape <feature>
```
- 规划 UX/UI 架构
- 生成设计 brief
- 确认设计方向

### Phase 3: 开发实施 (craft)
```bash
/impeccable craft <feature>
```
- 基于 DESIGN.md 的 token 开发组件
- 遵循 impeccable 的设计法则
- 避免反模式

### Phase 4: 质量检查 (audit)
```bash
/impeccable audit <target>
```
- 检查 a11y、性能、响应式
- 使用 design-md CLI 验证 token
- 检测反模式

### Phase 5: 最终打磨 (polish)
```bash
/impeccable polish <target>
```
- 设计系统对齐
- 动效优化
- 最终检查

## 文件结构

```
teaching-plan-system/
├── DESIGN.md                          # design-md 规范文件
├── PRODUCT.md                         # 项目设计上下文
├── .design/                           # 设计系统目录
│   ├── tokens/                        # 设计 token
│   │   ├── colors.json                # 颜色 token (DTCG)
│   │   ├── typography.json            # 字体 token
│   │   └── spacing.json               # 间距 token
│   ├── rules/                         # 设计规则
│   │   ├── anti-patterns.md           # 反模式清单
│   │   └── design-laws.md             # 设计法则
│   └── scripts/                       # 设计脚本
│       ├── audit.mjs                  # 审计脚本
│       └── lint.mjs                   # 检查脚本
├── frontend/
│   ├── src/
│   │   ├── styles/
│   │   │   ├── variables.css          # CSS 变量 (从 DESIGN.md 生成)
│   │   │   └── design-system.css      # 设计系统样式
│   │   └── ...
│   └── package.json
└── package.json                       # 根目录添加设计命令
```

## 整合后的设计系统改进

### 1. 颜色系统 → OKLCH
- 将现有 RGB/HEX 颜色转换为 OKLCH
- 更好的 perceptual uniformity
- 支持 impeccable 的 The OKLCH-Only Rule

### 2. 字体系统 → 模块化
- 使用 design-md 的 typography token
- 引入 impeccable 的排版原则
- 更好的字体层级

### 3. 组件系统 → 规范化
- 使用 design-md 的 component 规范
- 明确的变体命名（button-primary-hover）
- 避免嵌套变体

### 4. 反模式检测
- 自动检测 AI slop（紫色渐变、卡片套卡片等）
- 检测设计质量（行长度、padding、触摸目标）
- CLI 集成到 CI/CD

## 技术实现

### 1. 安装 CLI 工具
```bash
npm install -g @google/design.md
npm install -g impeccable
```

### 2. 创建 DESIGN.md
基于现有 variables.css，转换为 design-md 格式：
- YAML front matter: colors, typography, spacing, components
- Markdown body: 设计原理、使用规范

### 3. 创建 PRODUCT.md
项目设计上下文：
- Users: 高职教师、管理员
- Brand: 教育、专业、可信赖
- Principles: 清晰、高效、温暖

### 4. 配置 impeccable
在项目根目录创建：
- `.claude/skills/impeccable/` 或等效配置
- 自定义反模式（针对教育场景）
- 命令别名

### 5. 工作流脚本
创建 Makefile 或 package.json scripts：
```bash
make design-teach      # 初始化设计系统
make design-shape      # 规划新功能
make design-audit      # 审计设计质量
make design-lint       # 检查 token 规范
```

## 收益

1. **一致性**：单一来源的设计规范，所有组件遵循同一套 token
2. **质量**：impeccable 的设计法则和反模式检测提升设计质量
3. **效率**：23 个命令覆盖设计全生命周期
4. **协作**：DESIGN.md 作为设计-开发之间的契约
5. **可维护**：版本化的设计 token，支持 diff 和回归检测

## 下一步行动

1. 安装 CLI 工具
2. 基于现有设计创建 DESIGN.md
3. 创建 PRODUCT.md
4. 配置 impeccable 反模式
5. 创建整合脚本
6. 验证：运行 audit 和 lint
