# {{项目名称}} — 安全认证与权限文档

**文档编号：** DOC-012
**版本：** {{版本号}}
**创建日期：** {{创建日期}}
**最后更新：** {{更新日期}}
**面向读者：** 安全工程师、后端开发人员

> 本文档定义系统的认证机制、Token 管理策略、基于角色的访问控制（RBAC）权限矩阵和敏感数据处理规范。API 接口级认证详情引用 api-spec。

---

## 认证机制说明 [必填]

### 认证方式概述

| 认证方式 | 适用场景 | 说明 |
|---------|---------|------|
| {{认证方式一，如 JWT Bearer Token}} | Web 前端、移动端 | 用户登录后获取 Token，请求时携带于 Authorization 头 |
| {{认证方式二，如 API Key}} | 第三方系统集成 | 预先分配的固定密钥，用于服务间调用 |
| {{认证方式三，如 OAuth 2.0}} | 外部用户授权 | 委托第三方身份提供商认证 |

### 认证流程

```mermaid
sequenceDiagram
    participant User as 用户
    participant Client as 客户端
    participant Gateway as API 网关
    participant AuthSvc as 认证服务
    participant AppSvc as 业务服务

    User->>Client: 输入用户名/密码
    Client->>AuthSvc: POST /api/v1/auth/login
    AuthSvc->>AuthSvc: 验证凭据
    AuthSvc-->>Client: 返回 Access Token + Refresh Token

    Note over Client: 存储 Token

    Client->>Gateway: GET /api/v1/资源 (Authorization: Bearer Token)
    Gateway->>AuthSvc: 验证 Token
    AuthSvc-->>Gateway: Token 有效，返回用户信息和权限
    Gateway->>AppSvc: 转发请求（注入用户上下文）
    AppSvc-->>Client: 返回资源数据
```

> 📌 **假设 [AS-001]：** 假设主要认证方式为 JWT Bearer Token。实际认证方式（如集成 SSO、LDAP）待项目确认后更新。

### 密码策略

| 策略项 | 要求 |
|--------|------|
| 最小长度 | {{长度，如 8 位}} |
| 复杂度要求 | {{复杂度要求，如包含大小写字母、数字和特殊字符中的至少 3 种}} |
| 密码有效期 | {{有效期，如 90 天}} |
| 密码历史 | {{禁止重复次数，如 5 次}} |
| 失败锁定 | 连续失败 {{次数，如 5}} 次后锁定 {{时长，如 15 分钟}} |
| 密码哈希算法 | bcrypt（cost = 12） |

---

## Token 管理 [必填]

### Token 类型

| Token 类型 | 用途 | 有效期 | 存储位置（客户端） | 说明 |
|-----------|------|--------|-----------------|------|
| Access Token | 访问受保护资源 | {{有效期，如 2 小时}} | 内存（推荐）/ LocalStorage | 短期有效，包含用户身份和权限声明 |
| Refresh Token | 获取新的 Access Token | {{有效期，如 7 天}} | HttpOnly Cookie（推荐） | 长期有效，仅用于刷新，不包含业务权限 |

### Token 结构（JWT）

```json
// Header
{
  "alg": "HS256",
  "typ": "JWT"
}

// Payload
{
  "sub": "{{用户ID}}",
  "iss": "{{签发者}}",
  "iat": {{签发时间戳}},
  "exp": {{过期时间戳}},
  "roles": ["{{角色名}}", "{{角色名}}"],
  "permissions": ["{{权限标识}}", "{{权限标识}}"]
}

// Signature
HMACSHA256(
  base64UrlEncode(header) + "." + base64UrlEncode(payload),
  {{密钥}}
)
```

### Token 生成

```{{编程语言}}
// Access Token 生成示例
func generateAccessToken(user User) string {
    claims := Claims{
        Sub: user.ID,
        Roles: user.Roles,
        Permissions: user.Permissions,
        Exp: time.Now().Add({{Token 有效期}}).Unix(),
    }
    token := jwt.NewWithClaims(jwt.SigningMethodHS256, claims)
    return token.SignedString({{密钥}})
}
```

### Token 刷新流程

1. 客户端检测到 Access Token 即将过期（或在收到 401 响应后）
2. 客户端使用 Refresh Token 调用 `POST /api/v1/auth/refresh`
3. 认证服务验证 Refresh Token 有效性
4. 认证服务签发新的 Access Token 和 Refresh Token（Token 轮转）
5. 旧的 Refresh Token 立即失效

### Token 失效处理

| 场景 | 处理方式 |
|------|---------|
| 用户主动登出 | 将 Access Token 加入黑名单，失效 Refresh Token |
| 用户修改密码 | 使该用户所有活跃 Token 失效 |
| 管理员禁用用户 | 立即使该用户所有 Token 失效 |
| 检测到异常活动 | 主动使相关 Token 失效并通知用户 |
| Token 即将过期 | 提醒前端刷新 Token 或跳转登录页 |

> API 接口级的认证参数和 401/403 错误处理详见 [api-spec-template.md](../api-spec-template.md) 认证说明章节。

---

## RBAC 权限矩阵 [必填]

### 角色定义

| 角色编号 | 角色名称 | 角色描述 | 典型分配对象 |
|---------|---------|---------|------------|
| ROLE-001 | {{角色一}} | {{角色描述}} | {{典型用户类型}} |
| ROLE-002 | {{角色二}} | {{角色描述}} | {{典型用户类型}} |
| ROLE-003 | {{角色三}} | {{角色描述}} | {{典型用户类型}} |

### 资源定义

| 资源编号 | 资源名称 | 资源描述 | 所属模块 |
|---------|---------|---------|---------|
| RES-001 | {{资源一}} | {{资源描述}} | MOD-001 |
| RES-002 | {{资源二}} | {{资源描述}} | MOD-001 |
| RES-003 | {{资源三}} | {{资源描述}} | MOD-001 |
| RES-004 | {{资源四}} | {{资源描述}} | MOD-002 |
| RES-005 | {{资源五}} | {{资源描述}} | MOD-003 |

### 权限矩阵

> 以下矩阵以角色为行、资源为列，单元格填写对应的 CRUD 权限（C=创建、R=读取、U=更新、D=删除、-=无权限）。

| 角色 \ 资源 | {{资源一}} | {{资源二}} | {{资源三}} | {{资源四}} | {{资源五}} |
|-------------|----------|----------|----------|----------|----------|
| **{{角色一}}** | CRUD | CRUD | CRUD | CRUD | CRUD |
| **{{角色二}}** | R | CRUD | R | CRUD | - |
| **{{角色三}}** | R | R | R | - | - |

### 权限标识对照表

| 权限缩写 | 权限名称 | 对应操作 | 说明 |
|---------|---------|---------|------|
| C | 创建（Create） | `POST` | 新建资源 |
| R | 读取（Read） | `GET` | 查看资源 |
| U | 更新（Update） | `PUT` / `PATCH` | 修改资源 |
| D | 删除（Delete） | `DELETE` | 删除资源 |
| E | 导出（Export） | `GET`（导出端点） | 数据导出 |
| A | 审批（Approve） | `POST`（审批端点） | 审批操作 |
| - | 无权限 | - | 禁止访问 |

### 权限校验实现

```{{编程语言}}
// RBAC 中间件示例
func RequirePermission(resource string, action string) Middleware {
    return func(ctx *Context) {
        user := GetCurrentUser(ctx)
        if !user.HasPermission(resource, action) {
            return Error(403, "forbidden: insufficient permissions")
        }
        ctx.Next()
    }
}

// 使用示例
router.GET("/api/v1/{{资源}}", RequirePermission("{{资源}}", "R"), handler.List)
router.POST("/api/v1/{{资源}}", RequirePermission("{{资源}}", "C"), handler.Create)
router.PUT("/api/v1/{{资源}}/:id", RequirePermission("{{资源}}", "U"), handler.Update)
router.DELETE("/api/v1/{{资源}}/:id", RequirePermission("{{资源}}", "D"), handler.Delete)
```

> 📌 **假设 [AS-002]：** 以上 RBAC 矩阵基于当前假设的角色和资源定义。实际角色和资源待评审确认后更新。

---

## 敏感数据处理规范 [必填]

### 数据传输加密

| 传输路径 | 加密方式 | 说明 |
|---------|---------|------|
| 客户端 ↔ 服务端 | TLS 1.2+（HTTPS） | 所有外部通信强制使用 TLS |
| 服务间通信 | mTLS / TLS | 服务间调用使用双向 TLS 认证 |
| 数据库连接 | TLS | 数据库连接使用 TLS 加密 |

### 数据存储加密

| 数据类型 | 加密方式 | 说明 |
|---------|---------|------|
| 密码 | bcrypt（单向哈希） | cost ≥ 12，禁止使用 MD5/SHA1 |
| 手机号 | AES-256-GCM | 存储加密，仅授权服务可解密 |
| 身份证号 | AES-256-GCM | 存储加密，仅授权服务可解密 |
| 银行卡号 | AES-256-GCM | 存储加密，后端不存储 CVV |
| API Key / Secret | AES-256-GCM | 存储加密，禁止明文存储 |
| Token 签名密钥 | 环境变量 / 密钥管理服务 | 禁止硬编码在代码中 |
| 会话数据 | Cookie（HttpOnly + Secure + SameSite=Strict） | 防止 XSS 和 CSRF 攻击 |

### 数据脱敏规范

| 数据类型 | 脱敏规则 | 示例 |
|---------|---------|------|
| 手机号 | 中间 4 位替换为 `*` | `138****1234` |
| 身份证号 | 中间 10 位替换为 `*` | `110***********1234` |
| 银行卡号 | 仅显示后 4 位 | `****1234` |
| 邮箱 | `@` 前保留首尾字符，其余替换为 `*` | `a***b@example.com` |
| 姓名 | 保留姓，名替换为 `*` | `张*`、`张三*` |

### 日志安全规范

- 禁止在日志中记录密码（无论是否加密）
- 禁止在日志中记录完整 Token
- 禁止在日志中记录身份证号、银行卡号等敏感信息的原文
- 脱敏后的数据可记录（如手机号 `138****1234`）
- 安全事件（登录失败、权限拒绝等）必须记录日志

> 日志格式和级别的完整规范详见 [logging-guide.md](../logging-guide.md) 日志说明文档。

### 审计日志

| 审计事件 | 记录内容 | 保留周期 |
|---------|---------|---------|
| 用户登录/登出 | user_id, IP, 时间, 成功/失败 | {{保留周期，如 1 年}} |
| 权限变更 | 操作人, 目标用户, 变更内容, 时间 | {{保留周期}} |
| 敏感操作 | 操作人, 操作类型, 目标资源, 时间 | {{保留周期}} |
| 数据导出 | 操作人, 导出类型, 数据范围, 时间 | {{保留周期}} |
| 配置变更 | 操作人, 变更项, 变更前后值, 时间 | {{保留周期}} |

---

## 安全配置检查清单 [必填]

- [ ] 生产环境已关闭 DEBUG 模式
- [ ] 所有外部通信已启用 TLS 1.2+
- [ ] CORS 配置已限制为生产域名
- [ ] JWT 密钥已替换为随机生成的强密钥（≥ 256 bits）
- [ ] 数据库密码等凭据通过环境变量注入，不硬编码
- [ ] API 限流已启用
- [ ] 密码存储使用 bcrypt（cost ≥ 12）
- [ ] 敏感数据已按规范加密存储
- [ ] 审计日志已启用并正常记录
- [ ] 定期进行安全扫描和渗透测试

---

## 假设前提与待确认项 [必填]

> 以下安全策略基于当前信息推断生成，部分机制和工具需在安全评审后确认。

| 假设/待确认 | 影响范围 | 影响说明 |
|------------|---------|---------|
| > 📌 **假设 [AS-001]** | 认证方式 | 影响登录流程和 Token 处理逻辑的实现 |
| > 📌 **假设 [AS-002]** | 权限矩阵 | 影响 RBAC 中间件和权限校验逻辑 |
| > ⚠️ **待确认 [TBC-001]** | 加密方案 | 影响密钥管理和加密库选型 |
| > ⚠️ **待确认 [TBC-002]** | 合规要求 | 影响数据脱敏粒度和审计日志保留周期 |

---

## 参考文档

> 本文档的安全要求来源于 [spec-template.md](../spec-template.md) 安全要求章节。
> API 接口的认证方式和使用详见 [api-spec-template.md](../api-spec-template.md) 认证说明章节。
> 配置中的安全相关参数详见 [configuration-guide.md](../configuration-guide.md) 安全配置章节。
> 日志安全规范详见 [logging-guide.md](../logging-guide.md) 日志格式定义章节。
> 安全相关验收项详见 [acceptance-checklist-template.md](../acceptance-checklist-template.md) 安全验收项。
