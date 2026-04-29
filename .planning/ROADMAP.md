# Roadmap: v1.0-internal

## 里程碑总览

```
Phase 1: v1.0-rc1 安全加固       [COMPLETE] 
Phase 2: v1.0-rc2 编辑器性能优化   [COMPLETE]
Phase 3: v1.0-internal 发布打磨    [COMPLETE]
```

---

## Phase 1: v1.0-rc1 安全加固

**目标**: 堵死全部4个安全漏洞，系统不再有已知可利用攻击面。

### Phase 1.1: 注册角色校验 [CRITICAL]
- 移除客户端可控 `role` 参数
- 服务端硬编码新注册用户为 `TEACHER`
- 管理员创建用户接口加 `ensureAdmin` 守卫
- 文件: `backend/src/routes/auth.ts:13-85`
- 影响测试: 检查所有 `role: 'ADMIN'` 的测试用例

### Phase 1.2: JWT secret fail-fast [CRITICAL]
- 移除 `your-secret-key-change-in-production` 硬编码兜底
- 启动时校验 `JWT_SECRET` 存在且不为默认值，否则拒绝启动
- 文件: `backend/src/routes/auth.ts:8-12`, `backend/src/middleware/auth.ts:8-13`
- 同步更新: `backend/.env.example`

### Phase 1.3: DB URL fail-fast [CRITICAL]
- 移除 `postgresql://postgres:postgres@...` 硬编码兜底
- 启动时校验 `DATABASE_URL` 存在，否则拒绝启动
- 文件: `backend/src/lib/prisma.ts:9-12`
- 同步更新: `backend/.env.example`

### Phase 1.4: Docker Compose 安全化 [HIGH]
- 从 `docker-compose.yml` 删除所有硬编码密码
- 改用 `.env` 文件引用
- 创建 `docker-compose.prod.yml` 示例
- 更新 README 部署文档
- 文件: `docker-compose.yml:8-11, 46-50`, `README.md:148-152`

**验收标准**:
- [ ] `grep -r "your-secret-key" backend/` 返回空
- [ ] `grep -r "postgres:postgres" backend/src/` 返回空
- [ ] 不带 JWT_SECRET 启动后端 → 进程退出并报错
- [ ] 不带 DATABASE_URL 启动后端 → 进程退出并报错
- [ ] 注册接口 POST {role: "ADMIN"} → 返回 403 或忽略 role

---

## Phase 2: v1.0-rc2 编辑器性能优化

**目标**: 消灭编辑器输入卡顿，中大型教案编辑流畅。

### Phase 2.1: TipTapEditor 双重序列化修复 [CRITICAL]
- 消除每次按键的 JSON.stringify + HTML 对比双写
- 改为单一数据源（JSON），按需生成 HTML
- 文件: `frontend/src/components/TipTapEditor.vue:668-807`
- 预期: 按键延迟降低 60%+

### Phase 2.2: EditorView computed 链优化 [HIGH]
- 将整表单级别的 computed 拆分为按 section 计算
- 使用 memoization 或缓存中间结果
- 文件: `frontend/src/views/EditorView.vue:5878-5945`

### Phase 2.3: 自动草稿写入优化 [HIGH]
- 600ms 防抖改用 requestIdleCallback
- 增量序列化而非全量
- 文件: `frontend/src/views/EditorView.vue:6762-6792, 7853-7857`

### Phase 2.4: 隐藏编辑器懒挂载 [HIGH]
- v-show 改为 v-if + 按需挂载
- 非活跃 section 的 TipTapEditor 延迟初始化
- 文件: `frontend/src/views/EditorView.vue:920-2120`

### Phase 2.5: 滚动视口扫描优化 [MEDIUM]
- IntersectionObserver 替代 scroll + getBoundingClientRect
- 文件: `frontend/src/views/EditorView.vue:6019-6060, 7187-7190`

**验收标准**:
- [ ] Chrome DevTools Performance: 输入时 scripting < 16ms/frame
- [ ] 50 段教案内容编辑无明显掉帧
- [ ] 内存占用：8个编辑器场景 < 200MB

---

## Phase 3: v1.0-internal 发布打磨

**目标**: 达到内部试用可部署状态。

### Phase 3.1: 导出服务端口对齐 [COMPLETE]
- ✅ 统一为 8001，所有配置文件已更新
- 修改文件: `backend/src/routes/export.ts`, `docker-compose.yml`, `export-service/Dockerfile`, `export-service/main.py`

### Phase 3.2: 列表基础筛选 [COMPLETE]
- ✅ 前端添加 status 筛选（全部/草稿/已发布/已归档）
- ✅ 前端添加课程名称搜索（带 300ms 防抖）
- 修改文件: `frontend/src/views/HomeView.vue`

### Phase 3.3: 注册页最小化 [SKIPPED]
- 用户明确不需要自助注册功能
- 管理员创建账号流程已可用

### Phase 3.4: 发布前验证 [IN PROGRESS]
- Docker 全栈启动测试
- 核心链路端到端验证（登录→创建教案→编辑→导出→退出）
- 安全扫描复查

**验收标准**:
- [ ] `docker-compose up` 后所有服务健康
- [ ] 教师完整工作流可用
- [ ] 导出 Word/Excel/PDF 正常
- [ ] 无已知安全漏洞

---

## v1.1 候选（本次不做）
- 教案审核流程（提交→审核→反馈→驳回）
- 自助改密 + 个人资料页
- EditorView.vue 完整组件拆分
- E2E 测试
- CI/CD pipeline
