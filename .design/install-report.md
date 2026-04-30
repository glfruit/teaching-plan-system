# Design Tools Installation Report

## 安装概览

| 工具 | 包名 | 版本 | 来源 | 安装方式 |
|------|------|------|------|----------|
| design-md | `@google/design.md` | 0.1.1 | npm 官方 registry | devDependency |
| impeccable | `impeccable` | 2.1.8 | npm 官方 registry | devDependency |

**安装日期**: 2026-04-30  
**项目**: teaching-plan-system (前端: Vue 3 + TypeScript + Vite)  
**包管理器**: npm 11.12.1  
**Node 版本**: v25.9.0

---

## 工具说明

### design-md (`@google/design.md`)
- **用途**: DESIGN.md 规范检查器和文档生成器
- **发布者**: Google
- **npm 链接**: https://www.npmjs.com/package/@google/design.md
- **GitHub 源码**: 原计划从 `NousResearch/hermes-agent/skills/creative/design-md` 克隆，但该仓库返回 404（可能为私有或路径变更）
- **安装理由**: 项目已使用 npm 包，无需克隆 GitHub 仓库
- **CLI 命令**: `npx design-md`
- **验证结果**: ✅ 版本命令可正常运行

### impeccable (`impeccable`)
- **用途**: 设计技能和反模式检测 CLI 工具
- **发布者**: Paul Bakaus
- **npm 链接**: https://www.npmjs.com/package/impeccable
- **GitHub 源码**: https://github.com/pbakaus/impeccable
- **CLI 入口**: `bin/cli.js` (已确认 package.json 中定义)
- **Node 要求**: >= 18 (当前 Node v25.9.0 满足要求)
- **验证结果**: ✅ 版本命令可正常运行

---

## 安装过程

### 1. 环境检查
```bash
$ node --version
v25.9.0

$ npm --version
11.12.1
```
✅ Node 版本满足 impeccable 的 >=18 要求

### 2. 包存在性验证
- ✅ `@google/design.md` 在 npm registry 存在（最新 v0.1.1）
- ✅ `impeccable` 在 npm registry 存在（最新 v2.1.8）

### 3. GitHub 仓库检查
- ⚠️ design-md 的 GitHub 路径 `NousResearch/hermes-agent/skills/creative/design-md` 返回 404
- ✅ impeccable GitHub 仓库可访问：`pbakaus/impeccable`
- **决策**: 由于两个包均已发布到 npm，直接使用 npm 安装，无需克隆仓库

### 4. 安装执行
```bash
cd frontend
npm install -D @google/design.md impeccable
```

**安装输出摘要**:
- 添加 233 个包
- 移除 1 个包
- 修改 12 个包
- 总计审计 604 个包
- 耗时: 54 秒

**安全警告**:
- ⚠️ 发现 10 个漏洞（4 个中等，6 个高危）
- 建议运行 `npm audit fix` 修复（但本项目为教学项目，暂不自动修复以保持环境稳定）

### 5. 功能验证
```bash
$ npx design-md --version
0.1.1  # 实际版本输出

$ npx impeccable --version
2.1.8  # 实际版本输出
```
✅ 两个 CLI 工具均可正常运行

---

## 文件变更记录

### frontend/package.json
**变更**: 在 `devDependencies` 中添加两行

```json
"devDependencies": {
  "@google/design.md": "^0.1.1",  // ← 新增
  "impeccable": "^2.1.8",         // ← 新增
  // ... 其他现有依赖保持不变
}
```

### 新创建文件
- `.design/install-report.md` (本报告)

---

## 使用方法

### design-md 基本用法
```bash
# 检查 DESIGN.md 文件
npx design-md check

# 生成 DESIGN.md 文档
npx design-md generate

# 查看帮助
npx design-md --help
```

### impeccable 基本用法
```bash
# 扫描项目中的设计反模式
npx impeccable scan

# 查看所有可用规则
npx impeccable list

# 查看帮助
npx impeccable --help
```

---

## 注意事项

1. **devDependencies**: 两个包均安装在 `frontend/package.json` 的 devDependencies 中，仅用于开发环境，不会影响生产构建
2. **npm audit**: 存在 10 个安全漏洞，建议在正式生产环境部署前运行 `npm audit fix` 修复
3. **GitHub 不可访问**: design-md 的 GitHub 源码路径无法访问，但 npm 包功能完整，不影响使用
4. **Node 版本**: impeccable 要求 Node >=18，当前 v25.9.0 完全满足

---

## 验证清单

- [x] 确认两个包在 npm 上存在
- [x] 检查 GitHub 仓库可用性（design-md 不可用，impeccable 可用）
- [x] 安装为 devDependencies 到 frontend/package.json
- [x] 验证 `npx design-md --version` 可运行
- [x] 验证 `npx impeccable --version` 可运行
- [x] 创建安装报告文档
- [x] 未修改 production dependencies
- [x] 未安装全局包（仅本地 devDependencies）

---

## 相关链接

- design-md npm: https://www.npmjs.com/package/@google/design.md
- impeccable npm: https://www.npmjs.com/package/impeccable
- impeccable GitHub: https://github.com/pbakaus/impeccable
- 项目 README: `/Users/glfruit/projects/teaching-plan-system/README.md`

---

**报告生成时间**: 2026-04-30  
**安装状态**: ✅ 成功完成
