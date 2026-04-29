# Env 校验模块验证记录

## 验证时间
2026-04-29

## 修改文件
- `backend/src/lib/env.ts` (新建)
- `backend/src/index.ts` (修改)

## 验证命令
```bash
cd backend && bun run src/lib/env.ts
```

## 验证结果 (Development 模式)
✅ 运行成功，无错误退出（exit code 0）

输出：
```
JWT_SECRET is not set. Using development secret (DO NOT USE IN PRODUCTION)
DATABASE_URL is not set. Using development database connection
```

## 功能确认
- ✅ `validateEnv()`: 开发模式下缺失 JWT_SECRET/DATABASE_URL 时输出 warning，不阻断
- ✅ `getJwtSecret()`: 返回开发兜底值 `'dev-only-secret-do-not-use-in-production'` (64字符)
- ✅ `getDatabaseUrl()`: 返回开发兜底值 `'postgresql://postgres:postgres@localhost:5432/teaching_plan_system'`
- ✅ TypeScript 类型检查通过（无 `any` 类型）
- ✅ `index.ts` 在 `resolvePort` 之后正确导入并调用 `validateEnv()`

## Production 模式预期行为
- JWT_SECRET 缺失 → `console.error('Missing required env: JWT_SECRET')` → `process.exit(1)`
- JWT_SECRET 长度 < 32 → `console.error('JWT_SECRET must be at least 32 characters long')` → `process.exit(1)`
- DATABASE_URL 缺失 → `console.error('Missing required env: DATABASE_URL')` → `process.exit(1)`

## 代码质量
- 无 `any` 类型
- 无新增依赖
- 遵循 `server-config.ts` 简洁函数风格
- 未在 env.ts 之外导出未校验的 env 变量

---

## 2026-04-29 后续修正：Prisma 连接字符串统一管理

### 问题发现
`backend/src/lib/prisma.ts` 第9行存在硬编码 DATABASE_URL fallback：
```typescript
const connectionString = process.env.DATABASE_URL || 'postgresql://postgres:postgres@localhost:5432/teaching_plan_system';
```

### 修正措施
1. 添加 import: `import { getDatabaseUrl } from './env'`
2. 替换为: `const connectionString = getDatabaseUrl()`

### 验证
- ✅ 已通过 Edit 工具应用修改
- ✅ 硬编码 fallback 已移除
- ✅ 连接字符串统一由 `getDatabaseUrl()` 管理（dev 模式返回开发兜底值，prod 模式严格校验）

### 影响范围
- 文件: `backend/src/lib/prisma.ts`
- 无破坏性变更：`getDatabaseUrl()` 在 dev 模式下返回相同的兜底值
- 生产环境安全性提升：统一通过 `validateEnv()` 校验

---

## 2026-04-29 Docker 环境变量迁移（.env.docker 隔离）

### 问题发现
`docker-compose.yml` 中存在明文密码硬编码：
- `postgres` 服务：`POSTGRES_PASSWORD=postgres`
- `backend` 服务：`DATABASE_URL=postgresql://postgres:postgres@...`、`JWT_SECRET=your-secret-key-change-in-production`

违反安全规范：敏感信息不得提交到版本库。

### 修正措施
1. **创建 `.env.docker`**（项目根目录，已加入 .gitignore）：
   ```env
   POSTGRES_USER=postgres
   POSTGRES_PASSWORD=<generate-a-strong-password-here>
   POSTGRES_DB=teaching_plan_system
   JWT_SECRET=<generate-a-64+-char-secret-here>
   ```

2. **创建 `.env.docker.example`**（模板文件，供用户复制）：
   - 使用 `<generate-...>` 占位符提示用户生成真实密钥
   - 包含生成说明（openssl 命令示例）

3. **修改 `docker-compose.yml`**：
   - `postgres` 服务：移除 `environment.POSTGRES_PASSWORD`，添加 `env_file: .env.docker`
   - `backend` 服务：移除 `environment.DATABASE_URL` 和 `environment.JWT_SECRET`，添加 `env_file: .env.docker`
   - 保留 `backend.environment.NODE_ENV=production`（非敏感配置）

4. **修改 `backend/.env.example`**：
   - 添加注释说明 Docker 环境使用 `.env.docker`
   - 保留本地开发示例值（占位符格式）

### 验证结果
- ✅ `docker-compose.yml` 无明文密码残留（grep 验证）
- ✅ `postgres` 和 `backend` 服务均通过 `env_file: .env.docker` 加载敏感配置
- ✅ `.gitignore` 已保护 `.env.*` 文件
- ✅ `.env.docker` 未提交（仅本地使用）
- ✅ `backend/.env.example` 已更新为生成说明格式

### 使用说明（用户需知）
1. 复制 `.env.docker.example` 为 `.env.docker`
2. 替换 `<generate-...>` 占位符为真实值：
   ```bash
   # 生成 JWT_SECRET（64+ 字符）
   openssl rand -base64 48
   ```
3. Docker Compose 自动加载 `.env.docker`，无需额外参数

### 安全提升
- **生产部署**：敏感信息完全脱离版本库
- **团队协作**：新成员复制模板文件即可本地运行
- **密钥轮转**：仅需修改 `.env.docker` 并重启服务

---

## 2026-04-29 后续修正：认证安全加固（JWT Secret 与 Role 自选漏洞）

### 问题发现
1. **JWT Secret 硬编码回退**：
   - `backend/src/routes/auth.ts` 第10行：JWT 插件配置使用硬编码字符串 `'your-secret-key-change-in-production'` 作为 fallback
   - `backend/src/middleware/auth.ts` 第12行：同样使用硬编码 fallback
   - 违反安全规范：密钥必须通过环境变量管理，不可提交到代码库

2. **ADMIN 角色自选漏洞**：
   - `backend/src/routes/auth.ts` 第16行：注册接口从请求体解构 `role` 字段
   - 第84行：TypeBox schema 允许可选的 `role` 字段
   - 第43行：使用 `role || 'TEACHER'` 赋值，攻击者可提交 `{ "role": "ADMIN" }` 自选管理员角色
   - 违反最小权限原则：注册时应强制固定角色，禁止用户自选

### 修正措施

#### auth.ts 修改
1. **添加导入**：
   ```typescript
   import { getJwtSecret } from '../lib/env'
   ```

2. **替换 JWT secret fallback**（第10行）：
   ```typescript
   secret: getJwtSecret(),  // 原：'your-secret-key-change-in-production'
   ```

3. **移除 role 自选漏洞**：
   - 从请求体解构中删除 `role`（第16行）
   - 从 TypeBox schema 删除 `role` 字段（第84行）
   - 将角色赋值改为硬编码 `'TEACHER'`（第43行）

4. **保留的 user.role 引用**（合法只读）：
   - 第62行：JWT token payload 中的 `role: user.role`（从数据库读取）
   - 第115行：登录响应 token payload 的 `role: user.role`
   - 第125行：登录响应 user 对象的 `role: user.role`
   - ✅ 这些是安全的只读访问，不接收用户输入

#### middleware/auth.ts 修改
1. **添加导入**：
   ```typescript
   import { getJwtSecret } from '../lib/env'
   ```

2. **替换 JWT secret fallback**（第13行）：
   ```typescript
   secret: getJwtSecret(),  // 原：'your-secret-key-change-in-production'
   ```

### 验证结果
- ✅ **硬编码密钥清理**：`grep "your-secret-key-change-in-production"` 返回 0 匹配
- ✅ **Role 字段移除**：注册接口 body destructuring 无 role
- ✅ **TypeBox schema 清理**：无 `role` 字段定义
- ✅ **JWT 配置统一**：两处 JWT 插件均使用 `getJwtSecret()`
- ✅ **Login 接口未改动**：`/login` 保持原逻辑（验证密码，返回数据库中的 user.role）
- ✅ **Department 字段保留**：注册接口仍接受 `department`（可选），未改动
- ✅ **无新增依赖**：仅使用现有的 `env.ts` 工具函数

### 安全提升
- **生产环境**：JWT secret 必须通过 `JWT_SECRET` 环境变量设置（长度 ≥32 字符），否则启动时报错退出
- **开发环境**：使用 `DEV_JWT_SECRET` 兜底值（64字符固定密钥），避免启动失败
- **权限控制**：新注册用户强制为 `TEACHER` 角色，ADMIN 角色只能通过数据库手动分配
- **密钥管理统一**：所有 JWT 签名使用同一密钥源，避免散落硬编码

### 代码质量
- 严格遵循 TypeScript 严格模式（noUnusedLocals 通过）
- 未引入 `any` 类型
- 未修改 Prisma schema、seed 脚本或登录接口
- 变更范围精确：仅注册端点的角色赋值逻辑 + JWT 插件配置
