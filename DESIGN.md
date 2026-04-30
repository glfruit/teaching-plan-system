---
# Design System Tokens for Teaching Plan System
# Format: design-md v1.0
# Project: 教案管理系统 (Teaching Plan System)

colors:
  # Primary - Slate green scale (教育绿/石板绿)
  primary:
    50:  { oklch: "97% 0.01 145",  hex: "#f4f7f5",  rgb: "244 247 245" }
    100: { oklch: "94% 0.015 145", hex: "#e9eeeb",  rgb: "233 238 235" }
    200: { oklch: "88% 0.03 145",  hex: "#d1ddd5",  rgb: "209 221 213" }
    300: { oklch: "80% 0.04 145",  hex: "#b7c6bc",  rgb: "183 198 188" }
    400: { oklch: "65% 0.05 145",  hex: "#85998c",  rgb: "133 153 140" }
    500: { oklch: "55% 0.05 145",  hex: "#647269",  rgb: "100 114 105" }
    600: { oklch: "45% 0.05 145",  hex: "#435549",  rgb: "67 85 73" }
    700: { oklch: "38% 0.04 145",  hex: "#36453b",  rgb: "54 69 59" }
    800: { oklch: "33% 0.035 145", hex: "#2f3c34",  rgb: "47 60 52" }
    900: { oklch: "25% 0.03 145",  hex: "#1f3128",  rgb: "31 49 40" }

  # Neutral / Slate
  neutral:
    50:  { oklch: "98% 0.01 250", hex: "#f8fafc", rgb: "248 250 252" }
    100: { oklch: "96% 0.01 250", hex: "#f1f5f9", rgb: "241 245 249" }
    200: { oklch: "92% 0.02 250", hex: "#e2e8f0", rgb: "226 232 240" }
    300: { oklch: "86% 0.03 250", hex: "#cbd5e1", rgb: "203 213 225" }
    400: { oklch: "78% 0.04 250", hex: "#94a3b8", rgb: "148 163 184" }
    500: { oklch: "58% 0.04 250", hex: "#64748b", rgb: "100 116 139" }
    600: { oklch: "45% 0.03 250", hex: "#475569", rgb: "71 85 105" }
    700: { oklch: "37% 0.03 250", hex: "#334155", rgb: "51 65 85" }
    800: { oklch: "28% 0.03 250", hex: "#1e293b", rgb: "30 41 59" }
    900: { oklch: "25% 0.02 250", hex: "#0f172a", rgb: "15 23 42" }

  # Semantic
  semantic:
    success: { oklch: "65% 0.15 145", hex: "#059669", rgb: "5 150 105", name: "Emerald" }
    warning: { oklch: "75% 0.12 85",  hex: "#f59e0b", rgb: "245 158 11", name: "Amber" }
    error:   { oklch: "55% 0.18 25",  hex: "#dc2626", rgb: "220 38 38",  name: "Red" }
    info:    { oklch: "45% 0.05 145", hex: "#435549", rgb: "67 85 73",   name: "Slate Green" }

  # Text colors
  text:
    primary:   { oklch: "25% 0.02 250", hex: "#0f172a", rgb: "15 23 42" }
    secondary: { oklch: "45% 0.03 250", hex: "#334155", rgb: "51 65 85" }
    muted:     { oklch: "58% 0.04 250", hex: "#64748b", rgb: "100 116 139" }
    inverse:   { oklch: "100% 0 0",     hex: "#ffffff", rgb: "255 255 255" }

  # Background colors
  background:
    cream:       { oklch: "98% 0.01 250", hex: "#f8fafc", rgb: "248 250 252" }
    warm-white:  { oklch: "100% 0 0",     hex: "#ffffff", rgb: "255 255 255" }
    card:        { oklch: "100% 0 0",     hex: "#ffffff", rgb: "255 255 255" }
    hover:       { oklch: "96% 0.01 250", hex: "#f1f5f9", rgb: "241 245 249" }

  # Border colors
  border:
    light:  { oklch: "92% 0.02 250", hex: "#e2e8f0", rgb: "226 232 240" }
    medium: { oklch: "86% 0.03 250", hex: "#cbd5e1", rgb: "203 213 225" }

  # Accent / Tertiary
  accent:
    amber: { oklch: "60% 0.12 85", hex: "#a16207", rgb: "161 98 7" }

  # Editor-specific
  editor:
    blockquote-bg:     { oklch: "95% 0.015 145", hex: "#eef3f0" }
    code-bg:           { oklch: "92% 0.02 250",  hex: "#e2e8f0" }
    code-color:        { oklch: "35% 0.03 250",  hex: "#1e293b" }
    pre-bg:            { oklch: "25% 0.02 250",  hex: "#0f172a" }
    pre-color:         { oklch: "98% 0.01 250",  hex: "#f8fafc" }
    toolbar-hover-bg:  { oklch: "92% 0.02 250",  hex: "#e2e8f0" }
    toolbar-hover-text: { oklch: "35% 0.03 250",  hex: "#1e293b" }
    toolbar-active-bg: { oklch: "94% 0.02 145",  hex: "#e6eeea" }
    toolbar-active-text:{ oklch: "40% 0.04 145", hex: "#435549" }
    selected-cell:     { oklch: "55% 0.05 145",  alpha: 0.16, rgba: "rgba(100, 114, 105, 0.16)" }

  # Scrollbar
  scrollbar:
    track:      { oklch: "96% 0.01 250", hex: "#f1f5f9" }
    thumb:      { oklch: "58% 0.04 250", hex: "#64748b" }
    thumb-hover:{ oklch: "45% 0.03 250", hex: "#475569" }

  # Selection highlight
  selection:
    bg:   { oklch: "60% 0.15 250", alpha: 0.2, rgba: "rgba(59, 130, 246, 0.2)" }
    text: { oklch: "25% 0.02 250", hex: "#0f172a" }

# Typography system
typography:
  families:
    display: "'Noto Serif SC', 'Source Han Serif CN', Georgia, serif"
    body:    "'Inter', 'Noto Sans SC', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif"
    mono:    "'JetBrains Mono', 'Fira Code', 'Cascadia Code', monospace"

  scale:
    xs:  { size: "0.75rem",  lineHeight: 1.25,  usage: "Captions, timestamps, badges" }
    sm:  { size: "0.875rem", lineHeight: 1.5,   usage: "Secondary text, labels, metadata" }
    base:{ size: "1rem",     lineHeight: 1.6,   usage: "Body text, paragraphs, editor content" }
    lg:  { size: "1.125rem", lineHeight: 1.6,   usage: "Lead paragraphs, emphasis" }
    xl:  { size: "1.25rem",  lineHeight: 1.5,   usage: "Subsection titles, card headers" }
    2xl: { size: "1.5rem",   lineHeight: 1.4,   usage: "Section headings, dialog titles" }
    3xl: { size: "1.875rem", lineHeight: 1.3,   usage: "Page titles, major headings" }
    4xl: { size: "2.25rem",  lineHeight: 1.2,   usage: "Hero titles, display text" }

  weights:
    normal:   400
    medium:   500
    semibold: 600
    bold:     700

  lineHeights:
    tight:   1.25  # Headings, UI labels
    normal:  1.5   # Standard body
    relaxed: 1.625 # Long-form reading, editor

# Spacing system (8px base grid)
spacing:
  0:  "0"
  1:  "0.25rem"   # 4px
  2:  "0.5rem"    # 8px
  3:  "0.75rem"   # 12px
  4:  "1rem"      # 16px
  5:  "1.25rem"   # 20px
  6:  "1.5rem"    # 24px
  8:  "2rem"      # 32px
  10: "2.5rem"    # 40px
  12: "3rem"      # 48px
  16: "4rem"      # 64px
  20: "5rem"      # 80px
  24: "6rem"      # 96px
  32: "8rem"      # 128px
  40: "10rem"     # 160px
  48: "12rem"     # 192px
  56: "14rem"     # 224px
  64: "16rem"     # 256px

# Border radius
radius:
  none: "0"
  sm:   "0.25rem"   # 4px  - Buttons, tags, small chips
  md:   "0.375rem"  # 6px  - Input fields, small cards
  lg:   "0.5rem"    # 8px  - Cards, panels, modals
  xl:   "0.625rem"  # 10px - Large cards, feature containers
  2xl:  "0.75rem"   # 12px - Hero sections
  3xl:  "1rem"      # 16px - Full panels
  full: "9999px"    # Pill-shaped buttons, avatars

# Shadows (warm, paper-like)
shadows:
  sm:
    value: "0 1px 2px 0 rgb(15 23 42 / 0.05)"
    usage: "Subtle elevation, inset controls"
  md:
    value: "0 4px 6px -1px rgb(15 23 42 / 0.1)"
    usage: "Cards, dropdowns, popovers"
  lg:
    value: "0 10px 15px -3px rgb(15 23 42 / 0.12)"
    usage: "Modals, dialogs, elevated cards"
  xl:
    value: "0 20px 25px -5px rgb(15 23 42 / 0.15)"
    usage: "Full-screen overlays, toasts"
  warm:
    value: "0 4px 20px -2px rgb(67 85 73 / 0.15)"
    usage: "Primary cards, featured content"
  warm-lg:
    value: "0 10px 40px -4px rgb(67 85 73 / 0.2)"
    usage: "Hero cards, primary CTAs"
  inner:
    value: "inset 0 2px 4px 0 rgb(15 23 42 / 0.05)"
    usage: "Pressed states, inset inputs"

# Animation / Motion
animation:
  durations:
    fast:    "150ms"
    normal:  "200ms"
    slow:    "300ms"
    slower:  "500ms"
    emphasis:"600ms"

  easings:
    default:     "cubic-bezier(0.4, 0, 0.2, 1)"   # ease-in-out
    ease-in:     "cubic-bezier(0.4, 0, 1, 1)"
    ease-out:    "cubic-bezier(0, 0, 0.2, 1)"
    bounce:      "cubic-bezier(0.16, 1, 0.3, 1)"   # Slight overshoot
    spring:      "cubic-bezier(0.34, 1.56, 0.64, 1)" # Playful bounce

  keyframes:
    fadeIn:
      description: "Subtle upward fade for content reveal"
      from: { opacity: 0, transform: "translateY(10px)" }
      to:   { opacity: 1, transform: "translateY(0)" }
      duration: "600ms"
      easing: "ease-out"
    slideInUp:
      description: "More pronounced upward entrance"
      from: { opacity: 0, transform: "translateY(20px)" }
      to:   { opacity: 1, transform: "translateY(0)" }
      duration: "700ms"
      easing: "cubic-bezier(0.16, 1, 0.3, 1)"
    float:
      description: "Gentle floating motion for decorative elements"
      keyframes:
        - { percent: 0,   transform: "translate(0, 0) rotate(0deg)" }
        - { percent: 33,  transform: "translate(16px, -20px) rotate(2deg)" }
        - { percent: 66,  transform: "translate(-10px, 14px) rotate(-2deg)" }
        - { percent: 100, transform: "translate(0, 0) rotate(0deg)" }
      duration: "18s"
      easing: "ease-in-out"
      iteration: "infinite"
    floatDelayed:
      description: "Floating with offset timing"
      extends: "float"
      duration: "24s"
      delay: "-4s"

  stagger:
    base: "100ms"
    delays:
      - { class: "stagger-1", delay: "0.1s" }
      - { class: "stagger-2", delay: "0.2s" }
      - { class: "stagger-3", delay: "0.3s" }

# Component primitives
components:
  button:
    base:
      padding: "0.5rem 1rem"
      borderRadius: "var(--radius-sm)"
      fontWeight: "var(--font-medium)"
      fontSize: "var(--text-sm)"
      lineHeight: "1.5"
      transition: "all 200ms cubic-bezier(0.4, 0, 0.2, 1)"
      cursor: "pointer"
      display: "inline-flex"
      alignItems: "center"
      justifyContent: "center"
      gap: "0.5rem"
    variants:
      primary:
        background: "var(--color-primary-600)"
        color: "var(--text-inverse)"
        hover:
          background: "var(--color-primary-700)"
          shadow: "var(--shadow-md)"
        active:
          background: "var(--color-primary-800)"
          transform: "translateY(1px)"
        focus:
          ring: "2px solid var(--color-primary-300)"
          ringOffset: "2px"
      secondary:
        background: "var(--color-primary-100)"
        color: "var(--color-primary-800)"
        hover:
          background: "var(--color-primary-200)"
        active:
          background: "var(--color-primary-300)"
      ghost:
        background: "transparent"
        color: "var(--text-secondary)"
        hover:
          background: "var(--bg-hover)"
          color: "var(--text-primary)"
      outline:
        background: "transparent"
        color: "var(--color-primary-700)"
        border: "1px solid var(--border-medium)"
        hover:
          background: "var(--color-primary-50)"
          borderColor: "var(--color-primary-400)"
    sizes:
      sm:  { padding: "0.375rem 0.75rem", fontSize: "var(--text-xs)" }
      md:  { padding: "0.5rem 1rem",     fontSize: "var(--text-sm)" }
      lg:  { padding: "0.75rem 1.5rem",  fontSize: "var(--text-base)" }
      icon:{ padding: "0.5rem",          aspectRatio: "1/1" }

  card:
    base:
      background: "var(--bg-card)"
      borderRadius: "var(--radius-lg)"
      shadow: "var(--shadow-md)"
      padding: "var(--space-6)"
      transition: "shadow 200ms ease, transform 200ms ease"
    variants:
      elevated:
        shadow: "var(--shadow-lg)"
        hover:
          shadow: "var(--shadow-xl)"
          transform: "translateY(-2px)"
      flat:
        shadow: "none"
        border: "1px solid var(--border-light)"
      warm:
        shadow: "var(--shadow-warm)"
        hover:
          shadow: "var(--shadow-warm-lg)"
          transform: "translateY(-2px)"
      interactive:
        cursor: "pointer"
        hover:
          shadow: "var(--shadow-lg)"
          transform: "translateY(-2px)"
        active:
          transform: "translateY(0)"
          shadow: "var(--shadow-md)"

  input:
    base:
      padding: "0.5rem 0.75rem"
      borderRadius: "var(--radius-md)"
      border: "1px solid var(--border-medium)"
      background: "var(--bg-card)"
      color: "var(--text-primary)"
      fontSize: "var(--text-sm)"
      lineHeight: "1.5"
      transition: "border-color 200ms ease, box-shadow 200ms ease"
      width: "100%"
    states:
      placeholder:
        color: "var(--text-muted)"
      hover:
        borderColor: "var(--border-light)"
      focus:
        borderColor: "var(--color-primary-400)"
        ring: "2px solid var(--color-primary-100)"
      disabled:
        background: "var(--bg-hover)"
        color: "var(--text-muted)"
        cursor: "not-allowed"
      error:
        borderColor: "var(--color-error)"
        ring: "2px solid rgb(220 38 38 / 0.1)"

  dialog:
    overlay:
      background: "rgb(15 23 42 / 0.5)"
      backdropFilter: "blur(4px)"
    container:
      background: "var(--bg-card)"
      borderRadius: "var(--radius-xl)"
      shadow: "var(--shadow-xl)"
      maxWidth: "32rem"
      padding: "var(--space-6)"
      animation: "slideInUp 0.3s cubic-bezier(0.16, 1, 0.3, 1)"
    header:
      paddingBottom: "var(--space-4)"
      borderBottom: "1px solid var(--border-light)"
      marginBottom: "var(--space-4)"
    footer:
      paddingTop: "var(--space-4)"
      borderTop: "1px solid var(--border-light)"
      marginTop: "var(--space-4)"
      display: "flex"
      justifyContent: "flex-end"
      gap: "var(--space-3)"

  tooltip:
    base:
      background: "var(--color-primary-800)"
      color: "var(--text-inverse)"
      padding: "0.375rem 0.75rem"
      borderRadius: "var(--radius-md)"
      fontSize: "var(--text-xs)"
      shadow: "var(--shadow-md)"
      maxWidth: "16rem"

  badge:
    base:
      padding: "0.125rem 0.5rem"
      borderRadius: "var(--radius-full)"
      fontSize: "var(--text-xs)"
      fontWeight: "var(--font-medium)"
      lineHeight: "1.25"
    variants:
      success:
        background: "rgb(5 150 105 / 0.1)"
        color: "var(--color-success)"
      warning:
        background: "rgb(245 158 11 / 0.1)"
        color: "var(--color-warning)"
      error:
        background: "rgb(220 38 38 / 0.1)"
        color: "var(--color-error)"
      info:
        background: "rgb(67 85 73 / 0.1)"
        color: "var(--color-info)"

# Z-index scale
zIndex:
  base:     0
  dropdown: 100
  sticky:   200
  fixed:    300
  modal:    400
  popover:  500
  tooltip:  600
  toast:    700
  noise:    9999  # Paper texture overlay

# Breakpoints (mobile-first)
breakpoints:
  sm:  "640px"
  md:  "768px"
  lg:  "1024px"
  xl:  "1280px"
  2xl: "1536px"

# Dark mode overrides (prepared)
dark:
  colors:
    background:
      cream:       { oklch: "18% 0.02 250", hex: "#0f172a" }
      card:        { oklch: "22% 0.03 250", hex: "#1e293b" }
      hover:       { oklch: "25% 0.03 250", hex: "#27354d" }
    text:
      primary:     { oklch: "95% 0.01 250", hex: "#f1f5f9" }
      secondary:   { oklch: "80% 0.02 250", hex: "#cbd5e1" }
      muted:       { oklch: "65% 0.02 250", hex: "#94a3b8" }
      inverse:     { oklch: "25% 0.02 250", hex: "#0f172a" }
    border:
      light:       { oklch: "30% 0.03 250", hex: "#334155" }
      medium:      { oklch: "35% 0.03 250", hex: "#475569" }
    primary:
      50:  { oklch: "25% 0.03 145", hex: "#1f3128" }
      100: { oklch: "30% 0.04 145", hex: "#2f3c34" }
      200: { oklch: "38% 0.04 145", hex: "#36453b" }
      300: { oklch: "45% 0.05 145", hex: "#435549" }
      400: { oklch: "55% 0.05 145", hex: "#647269" }
      500: { oklch: "65% 0.05 145", hex: "#85998c" }
      600: { oklch: "75% 0.04 145", hex: "#b7c6bc" }
      700: { oklch: "85% 0.03 145", hex: "#d1ddd5" }
      800: { oklch: "90% 0.02 145", hex: "#e9eeeb" }
      900: { oklch: "95% 0.01 145", hex: "#f4f7f5" }
---

# 设计原理

教案管理系统面向高职院校教师，需要在专业性与温度感之间取得平衡。设计系统围绕三个核心原则构建：

1. **教育专业性** - 沉稳的配色与清晰的排版传递学术可信度
2. **书写温度感** - 纸纹质感、暖色阴影与衬线字体营造书写氛围
3. **数字效率** - 简洁的组件模式与一致的间距系统确保操作高效

---

## 色彩哲学

### 主色：石板绿 (Slate Green)

选择 `#647269`（石板绿）作为主色，源于教育场景的直觉：

- **自然联想** - 黑板、粉笔、校园绿植，绿色是教育场景的天然色
- **中性平衡** - 相比纯绿色，石板绿带有灰度，更沉稳专业，不刺眼
- **文化适配** - 在中国教育语境中，绿色象征成长与希望，但过饱和显得幼稚；灰绿色恰好平衡

OKLCH 参数 `oklch(55% 0.05 145)` 说明这是一个低彩度、中明度的绿色（hue 145 位于黄绿区间），既保留了绿色的生机感，又因低彩度（0.05）而显得克制。

### 背景：暖白与奶油色

`#f8fafc`（奶油色/暖白）作为页面背景，替代纯白：

- **纸质感** - 模拟纸张的微弱黄色调，配合 SVG noise 纹理叠加，营造实体书写感
- **护眼性** - 相比纯白（#fff）的 100% 亮度，奶油色约 98% 亮度，长时间阅读更舒适
- **层次构建** - 卡片使用纯白（#fff），与奶油色背景形成微妙层次，避免平面感

### 语义色

- **成功（Emerald）** - 与主色同色相（145），形成家族感，用于保存、完成状态
- **警告（Amber）** - 暖黄色提醒，与红色的紧急感形成梯度，用于草稿、待办
- **错误（Red）** - 高对比度红色，确保可访问性，用于删除、校验失败

---

## 字体策略

### 展示字体：Noto Serif SC

选择思源宋体（Noto Serif SC）作为展示字体（标题、关键数据）：

- **文化认同** - 宋体是中国印刷传统字体，传递学术、正式、可信赖的感受
- **阅读仪式感** - 教案是教师的核心工作成果，衬线字体的笔画粗细变化赋予"出版感"
- **中西混排** - Source Han Serif CN 覆盖 CJK，Georgia 作为西文 fallback，确保混排时基线对齐

### 正文字体：Inter + Noto Sans SC

选择 Inter（西文）与思源黑体（中文）组合：

- **屏幕优化** - Inter 专为屏幕 UI 设计，字腔开阔，小字号清晰
- **中性现代** - 无衬线字体减少视觉噪音，适合数据密集的管理界面
- **系统级 fallback** - `-apple-system` 与 `BlinkMacSystemFont` 确保在 macOS/iOS 上优先使用系统字体，提升渲染性能

### 等宽字体：JetBrains Mono

用于代码块、JSON 展示、教案模板变量等：

- **易区分** - `l`/`1`/`I` 与 `0`/`O` 字形区分明显
- **连字支持** - `=>` `!=` 等编程连字（若启用）提升代码可读性

---

## 排版规则

### 行宽控制

正文最大行宽限制在 `65ch`（约 35 个汉字）：

- 人类视觉的最佳阅读行宽约为 45-75 个拉丁字符，中文约 25-35 字
- 超过此宽度，眼球扫视行末跳回行首的疲劳度显著增加
- 编辑器场景（TipTap）使用 `1.8` 行高与 `0.75em` 段间距，模拟 Word 文档的阅读节奏

### 标题层级

| 层级 | 字体 | 大小 | 字重 | 用途 |
|------|------|------|------|------|
| H1 | Noto Serif SC | 1.75rem | 400 | 教案标题、页面主标题 |
| H2 | Noto Serif SC | 1.5rem | 400 | 模块标题、章节名 |
| H3 | Inter / Noto Sans SC | 1.25rem | 600 | 小节标题、卡片标题 |
| Body | Inter / Noto Sans SC | 1rem | 400 | 正文、描述 |
| Caption | Inter / Noto Sans SC | 0.875rem | 400 | 辅助信息、元数据 |

**规则**：
- H1/H2 使用 400 字重（Regular），依赖字号与字体本身区分层级，避免过粗显得笨拙
- H3 起使用 600 字重（Semibold），在较小字号下保持清晰度
- 标题 margin-top 统一为 `0.75em`，margin-bottom 为 `0.5em`，形成紧凑的垂直节奏

---

## 间距系统

基于 8px 网格（`0.5rem`），所有间距token为 8 的倍数：

```
4px  → 0.25rem  → space-1   → 图标内边距、紧凑间隙
8px  → 0.5rem   → space-2   → 组件内部小间隙
16px → 1rem     → space-4   → 卡片内边距、表单项间距
24px → 1.5rem   → space-6   → 卡片内部区块间距
32px → 2rem     → space-8   → 卡片之间、模块间距
48px → 3rem     → space-12  → 页面区块间距
64px → 4rem     → space-16  → 大区块分隔
```

**设计意图**：
- 8px 是 4px（最小可辨识间隙）与 16px（明确分隔）的中点，兼具精细与清晰
- rem 单位确保间距随用户字体缩放偏好同步调整，符合无障碍要求
- 避免使用奇数像素（如 5px、7px），保持视网膜屏上的锐边渲染

---

## 组件规范

### 按钮 (Button)

**圆角策略**：按钮使用 `radius-sm`（4px），卡片使用 `radius-lg`（8px）

- **分层逻辑** - 较小的圆角让按钮保持"控件感"，较大的圆角让卡片保持"容器感"
- **全局强制** - 通过 CSS `button:not([class*='rounded-full'])` 全局强制 4px 圆角，避免开发中随意使用大圆角破坏专业感

**变体**：
- `primary` - 用于主要操作（保存、提交），深绿背景 + 白字
- `secondary` - 用于次要操作（取消、返回），浅绿背景 + 深绿字
- `ghost` - 用于工具栏、图标按钮，无背景，hover 时显示浅灰背景
- `outline` - 用于中性操作（预览、导出），边框按钮

**状态**：
- Hover：`shadow-md` 提升，背景加深
- Active：`translateY(1px)` 下压反馈
- Focus：`2px` 主色外描边（ring），确保键盘导航可见性

### 卡片 (Card)

**阴影策略**：使用"暖阴影"（warm shadow），以主色（石板绿）为阴影源色：

```css
box-shadow: 0 4px 20px -2px rgb(67 85 73 / 0.15);
```

- 相比纯黑/灰阴影，暖阴影与页面主色调呼应，营造"纸张在桌面上的投影"效果
- `shadow-warm-lg` 用于强调卡片（如统计概览），`shadow-md` 用于普通内容卡片

**变体**：
- `elevated` - 悬停时上浮 2px + 阴影加深，用于可点击卡片
- `flat` - 无阴影 + 浅边框，用于信息展示面板
- `warm` - 暖色阴影，用于特色内容、教师作品展示

### 输入框 (Input)

**边框策略**：
- 默认状态使用 `border-medium`（`#cbd5e1`），与背景对比度约 3:1，既可见又不突兀
- Focus 状态边框变为 `primary-400`，并添加 `2px` 浅绿光环（ring），对比度提升至 4.5:1
- Error 状态边框变为红色，光环使用红色 10% 透明度，避免过于刺眼

### 对话框 (Dialog)

**动画**：
- 遮罩层：`fadeIn` 0.2s，透明度 0 → 0.5
- 内容区：`slideInUp` 0.3s，从下方 20px 滑入，使用 `cubic-bezier(0.16, 1, 0.3, 1)` 缓动（轻微过冲，赋予弹性感）

**布局**：
- 最大宽度 32rem（约 512px），适合中文短内容的阅读宽度
- 头部与底部分隔线使用 `border-light`，保持结构清晰

---

## 动画规范

### 入场动画

| 动画 | 持续时间 | 缓动 | 用途 |
|------|----------|------|------|
| fadeIn | 600ms | ease-out | 页面元素初次渲染、列表项加载 |
| slideInUp | 700ms | cubic-bezier(0.16, 1, 0.3, 1) | 模态框、通知、强调卡片 |

**stagger 延迟**：
- 列表、卡片组使用 stagger 延迟（100ms 递增），营造"依次浮现"的节奏感
- 最多延迟到 300ms（stagger-3），避免过长的等待

### 交互动画

| 元素 | 过渡属性 | 持续时间 | 说明 |
|------|----------|----------|------|
| 按钮 hover | background, shadow, transform | 200ms | 快速反馈，无迟滞感 |
| 卡片 hover | shadow, transform | 200ms | 上浮 2px + 阴影加深 |
| 输入框 focus | border-color, box-shadow | 200ms | 边框变色 + 光环扩散 |
| 链接 hover | color | 150ms | 几乎瞬时，符合预期 |

### 装饰动画

- **float** - 18s 周期，用于登录页、空状态页面的装饰性几何图形
- **floatDelayed** - 24s 周期，-4s 延迟，与 float 形成异步运动，避免机械感

### 减弱动画 (Reduced Motion)

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

- 尊重系统"减少动画"设置，所有动画瞬间完成（0.01ms）
- 不直接移除动画属性，避免依赖动画的 JavaScript 回调失效

---

## 暗色模式

暗色模式 token 已预定义（见 YAML front matter `dark` 节），尚未全面启用。设计原则：

- **背景反转** - 奶油色（#f8fafc）→ 深 slate（#0f172a），保持色相一致性
- **主色反转** - 原 `primary-50` 变为暗色模式的 `primary-900`，形成映射
- **阴影弱化** - 暗色模式下阴影使用纯黑 + 更高透明度，避免色彩污染
- **对比度保持** - 所有文本对比度维持在 WCAG AA 标准（4.5:1）以上

---

## 无障碍

### 色彩对比度

| 场景 | 前景色 | 背景色 | 对比度 | 等级 |
|------|--------|--------|--------|------|
| 正文 | `#334155` (oklch 45% 0.03 250) | `#f8fafc` (oklch 98% 0.01 250) | 约 7:1 | AAA |
| 主要按钮文字 | `#ffffff` | `#435549` (oklch 45% 0.05 145) | 约 7:1 | AAA |
| 辅助文字 | `#64748b` (oklch 58% 0.04 250) | `#f8fafc` | 约 4.6:1 | AA |
| 禁用状态 | `#94a3b8` (oklch 78% 0.04 250) | `#f1f5f9` (oklch 96% 0.01 250) | 约 2.5:1 | 不适用 |

### 焦点状态 (Focus States)

- 所有交互元素必须有可见的焦点指示器
- 默认焦点环：`2px solid var(--color-primary-300)`，offset `2px`
- 焦点环颜色与背景对比度 ≥ 3:1（WCAG 2.2 Focus Appearance 要求）
- 不依赖 outline:none 移除焦点样式，除非提供替代方案

### 键盘导航

- Tab 键遍历顺序遵循视觉流（从左到右，从上到下）
- 模态对话框打开时，焦点 trapped 在对话框内（Focus Trap）
- Escape 键关闭模态、下拉菜单、Toast

### 屏幕阅读器

- 图标按钮必须有 `aria-label` 描述操作
- 表单字段必须关联 `<label>` 或使用 `aria-labelledby`
- 动态内容更新（如保存成功）使用 `aria-live="polite"` 通知

### 触控适配

- 最小触控目标：44×44px（WCAG 2.5.5）
- 按钮实际尺寸：高度 ≥ 32px（sm）/ 40px（md）/ 48px（lg）
- 触控设备 hover 状态不遮挡内容

---

## 纹理与氛围

### 纸纹叠加

页面全局叠加 SVG noise 纹理：

```css
body::before {
  content: '';
  position: fixed;
  inset: 0;
  pointer-events: none;
  opacity: 0.025;
  z-index: 9999;
  background-image: url("data:image/svg+xml,..."); /* fractalNoise */
}
```

- **透明度 0.025** - 极低，仅在纯色大色块上隐约可见，不干扰文字阅读
- **fixed 定位** - 不随滚动移动，避免性能问题
- **pointer-events: none** - 不阻挡交互
- **z-index: 9999** - 位于最上层，但透明无感

### 自定义滚动条

```css
::-webkit-scrollbar {
  width: 10px;
}
::-webkit-scrollbar-track {
  background: var(--bg-hover);      /* #f1f5f9 */
}
::-webkit-scrollbar-thumb {
  background: var(--text-muted);    /* #64748b */
  border-radius: 5px;
  border: 2px solid var(--bg-hover);
}
::-webkit-scrollbar-thumb:hover {
  background: var(--text-secondary); /* #475569 */
}
```

- 滚动条滑块使用中性灰，与主色无关，避免视觉污染
- 滑块周围留 2px 边框，形成"轨道"感
- Hover 时加深，提供交互反馈

---

## 使用指南

### 新增组件

1. **颜色选择** - 优先使用语义 token（`var(--color-success)`），而非直接使用色值
2. **间距选择** - 使用 8px 倍数，避免魔法数字（如 `margin: 7px`）
3. **圆角选择** - 控件（按钮、输入框）用 `sm`，容器（卡片、面板）用 `lg`
4. **阴影选择** - 普通卡片用 `md`，强调卡片用 `warm`，模态用 `lg`

### Tailwind 配置映射

本项目使用 Tailwind CSS v4，token 通过 CSS 变量注入：

```css
:root {
  --color-primary-500: 100 114 105;
  /* ... */
}
```

Tailwind 使用 `rgb(var(--color-primary-500))` 形式引用，支持透明度操作（如 `bg-primary-500/10`）。

### 设计决策记录

| 日期 | 决策 | 原因 |
|------|------|------|
| 2026-02 | 主色定为石板绿 | 教育场景 + 专业感 |
| 2026-02 | 按钮圆角 4px，卡片圆角 8px | 分层策略，避免过"软" |
| 2026-02 | 使用 OKLCH 定义 token | 感知均匀，便于暗色模式推导 |
| 2026-02 | 纸纹纹理 opacity 0.025 | 可感知但不干扰 |
| 2026-02 | 标题使用 400 字重 | 衬线字体本身具有足够区分度 |

---

*Design System Version: 1.0*  
*Last Updated: 2026-04-30*  
*Maintainer: Frontend Team*
