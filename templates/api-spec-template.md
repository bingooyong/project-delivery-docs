# {{项目名称}} — API 接口文档

**文档编号：** DOC-004
**版本：** {{版本号}}
**创建日期：** {{创建日期}}
**最后更新：** {{更新日期}}
**面向读者：** 前端开发、测试工程师、系统集成方

> 本文档基于 [design-template.md](../design-template.md) 的核心接口列表章节展开，定义所有 API 端点的请求格式、响应格式、错误码和认证方式。

---

## 接口规范说明 [必填]

### 基础信息

| 项目 | 说明 |
|------|------|
| 基础路径（Base URL） | `{{https://api.example.com/v1}}` |
| 数据格式 | JSON |
| 字符编码 | UTF-8 |
| 认证方式 | {{认证方式，如 JWT Bearer Token}} |
| 请求头（Header） | `Content-Type: application/json`；`Authorization: Bearer {{token}}` |

### 编号体系

本文档中的接口编号使用 `API-XXX-001` 格式（模块前缀-3 位数字），确保在多模块项目中编号唯一。

| 编号前缀 | 格式示例 | 说明 |
|---------|---------|------|
| API- | API-{{模块前缀}}-001 | 接口编号，按模块分组，模块内连续编号 |

### 通用响应格式

**成功响应：**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    {{响应数据字段}}
  }
}
```

**分页响应：**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "items": [{{数据列表}}],
    "pagination": {
      "page": 1,
      "page_size": 20,
      "total": {{总数}},
      "total_pages": {{总页数}}
    }
  }
}
```

**错误响应：**

```json
{
  "code": {{错误码}},
  "message": "{{错误消息}}",
  "detail": "{{错误详情，可选}}"
}
```

> 字段命名统一使用 snake_case 风格。

---

## 接口列表 [必填]

> 列出所有 API 接口，按模块分组。每个接口包含完整的请求和响应定义。

### 模块：{{模块名称一}}（MOD-{{模块前缀}}）

#### API-{{MOD}}-001：{{接口名称}}

- **方法：** `GET`
- **路径：** `/api/v1/{{路径}}`
- **描述：** {{接口功能描述}}
- **认证：** {{是/否}}
- **权限：** {{所需角色/权限}}

**请求参数：**

| 参数名 | 位置 | 类型 | 必填 | 说明 | 示例值 |
|--------|------|------|------|------|--------|
| `{{参数名}}` | query | `string` | 是 | {{参数说明}} | `{{示例值}}` |
| `{{参数名}}` | query | `integer` | 否 | {{参数说明}} | `{{示例值}}` |

**请求示例：**

```http
GET /api/v1/{{路径}}?{{参数名}}={{示例值}} HTTP/1.1
Host: {{api.example.com}}
Authorization: Bearer {{token}}
```

**成功响应：**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "id": 1,
    "name": "{{示例名称}}",
    "status": "{{示例状态}}",
    "created_at": "{{2024-01-01T00:00:00Z}}",
    "updated_at": "{{2024-01-01T00:00:00Z}}"
  }
}
```

**响应字段说明：**

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `id` | `integer` | 唯一标识 |
| `name` | `string` | {{字段说明}} |
| `status` | `string` | {{字段说明}} |
| `created_at` | `string(datetime)` | 创建时间（ISO 8601） |
| `updated_at` | `string(datetime)` | 最后更新时间（ISO 8601） |

**错误码：**

| 错误码 | HTTP 状态码 | 说明 |
|--------|-----------|------|
| {{错误码}} | 404 | {{说明}} |

---

#### API-{{MOD}}-002：{{接口名称}}

- **方法：** `POST`
- **路径：** `/api/v1/{{路径}}`
- **描述：** {{接口功能描述}}
- **认证：** 是
- **权限：** {{所需角色/权限}}

**请求体：**

```json
{
  "name": "{{字段值}}",
  "description": "{{字段值}}",
  "type": "{{字段值}}"
}
```

**请求体字段说明：**

| 字段名 | 类型 | 必填 | 说明 | 校验规则 |
|--------|------|------|------|---------|
| `name` | `string` | 是 | {{字段说明}} | 长度 1-255 |
| `description` | `string` | 否 | {{字段说明}} | 最大 2000 字符 |
| `type` | `string` | 是 | {{字段说明}} | 枚举值见下方说明 |

**type 枚举值：**

| 值 | 说明 |
|---|------|
| `{{枚举值1}}` | {{说明}} |
| `{{枚举值2}}` | {{说明}} |

**请求示例：**

```http
POST /api/v1/{{路径}} HTTP/1.1
Host: {{api.example.com}}
Authorization: Bearer {{token}}
Content-Type: application/json

{
  "name": "{{示例值}}",
  "description": "{{示例值}}",
  "type": "{{示例值}}"
}
```

**成功响应：**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "id": 1,
    "name": "{{示例值}}",
    "description": "{{示例值}}",
    "type": "{{示例值}}",
    "created_at": "{{2024-01-01T00:00:00Z}}"
  }
}
```

**错误码：**

| 错误码 | HTTP 状态码 | 说明 |
|--------|-----------|------|
| {{错误码}} | 400 | 请求参数校验失败 |
| {{错误码}} | 401 | 未认证 |
| {{错误码}} | 403 | 无操作权限 |

---

### 模块：{{模块名称二}}（MOD-{{模块前缀}}）

#### API-{{MOD}}-001：{{接口名称}}

- **方法：** `GET`
- **路径：** `/api/v1/{{路径}}`
- **描述：** {{接口功能描述}}
- **认证：** {{是/否}}
- **权限：** {{所需角色/权限}}

**请求参数：**

| 参数名 | 位置 | 类型 | 必填 | 说明 | 示例值 |
|--------|------|------|------|------|--------|
| `{{参数名}}` | path | `integer` | 是 | {{参数说明}} | `1` |
| `{{参数名}}` | query | `string` | 否 | {{参数说明}} | `{{示例值}}` |

**成功响应：**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    {{响应数据字段}}
  }
}
```

---

## 请求/响应格式 [必填]

### 通用字段规范

> 所有接口的请求和响应字段统一使用以下命名风格。与 [database-design-template.md](../database-design-template.md) 中数据库字段名保持一致。

| 字段类型 | 命名风格 | 示例 |
|---------|---------|------|
| 常规字段 | snake_case | `user_name`, `created_at` |
| ID 字段 | `id` 或 `{entity}_id` | `id`, `user_id`, `order_id` |
| 布尔字段 | `is_` 或 `has_` 前缀 | `is_active`, `has_permission` |
| 时间字段 | `_at` 后缀（ISO 8601 格式） | `created_at`, `updated_at`, `deleted_at` |
| 列表字段 | `_list` 后缀或复数形式 | `items`, `tag_list` |
| 金额字段 | `_amount` 或 `_price` 后缀，单位分为整数 | `total_amount`, `unit_price` |

### 分页规范

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `page` | `integer` | 当前页码，从 1 开始 |
| `page_size` | `integer` | 每页条数，默认 20 |
| `total` | `integer` | 总记录数 |
| `total_pages` | `integer` | 总页数 |

### 排序规范

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `sort_by` | `string` | 排序字段，默认 `created_at` |
| `sort_order` | `string` | 排序方向：`asc`（升序）/ `desc`（降序），默认 `desc` |

---

## 错误码表 [必填]

### 通用错误码

| 错误码 | HTTP 状态码 | 错误类型 | 说明 | 处理建议 |
|--------|-----------|---------|------|---------|
| 1001 | 400 | `invalid_param` | 请求参数校验失败 | 检查请求参数格式 |
| 1002 | 400 | `missing_param` | 缺少必填参数 | 补充必填参数 |
| 1003 | 400 | `invalid_format` | 参数格式错误 | 修正参数格式 |
| 2001 | 401 | `unauthorized` | 未认证或 Token 失效 | 重新登录获取 Token |
| 2002 | 403 | `forbidden` | 无操作权限 | 检查用户权限 |
| 3001 | 404 | `not_found` | 请求的资源不存在 | 检查资源 ID |
| 4001 | 409 | `conflict` | 资源冲突（如重复创建） | 检查资源是否已存在 |
| 5001 | 500 | `internal_error` | 服务器内部错误 | 联系运维团队 |
| 5002 | 503 | `service_unavailable` | 服务暂时不可用 | 稍后重试 |

### 业务错误码

| 错误码 | HTTP 状态码 | 错误类型 | 说明 |
|--------|-----------|---------|------|
| {{业务错误码}} | {{HTTP 状态码}} | {{错误类型}} | {{说明}} |
| {{业务错误码}} | {{HTTP 状态码}} | {{错误类型}} | {{说明}} |

---

## 认证说明 [必填]

### 认证方式

> 本系统采用 {{认证方式}} 进行接口认证。

### 认证流程

```mermaid
sequenceDiagram
    participant Client as 客户端
    participant Server as API 服务
    participant Auth as 认证服务

    Client->>Server: POST /api/v1/auth/login
    Server->>Auth: 验证用户凭据
    Auth-->>Server: 返回用户信息
    Server-->>Client: 返回 Token
    Note over Client: 存储 Token
    Client->>Server: GET /api/v1/{{资源}} (Header: Bearer Token)
    Server->>Auth: 验证 Token
    Auth-->>Server: Token 有效
    Server-->>Client: 返回资源数据
```

### Token 管理

| 属性 | 说明 |
|------|------|
| Token 类型 | Bearer Token |
| Token 格式 | JWT（JSON Web Token） |
| 有效期 | {{Token 有效期}} |
| 刷新机制 | {{刷新机制描述}} |
| 存储位置 | {{存储位置说明}} |

### 请求头示例

```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.{{payload}}.{{signature}}
```

### 鉴权失败处理

| HTTP 状态码 | 说明 | 客户端处理 |
|-----------|------|-----------|
| 401 | Token 缺失或无效 | 跳转登录页 |
| 401 | Token 已过期 | 尝试刷新 Token，失败则跳转登录页 |
| 403 | 权限不足 | 提示用户无权访问该资源 |

> 📌 **假设 [AS-001]：** 假设认证方式为 JWT Bearer Token。实际认证机制待项目确认后更新。

---

## 参考文档

> 本文档的接口定义来源于 [design-template.md](../design-template.md) 核心接口列表章节。
> 数据库字段与接口响应字段的对应关系详见 [database-design-template.md](../database-design-template.md)。
> 安全认证的完整说明详见 [security-auth-guide.md](../security-auth-guide.md) 安全认证与权限文档。
