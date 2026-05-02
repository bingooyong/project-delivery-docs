# {{项目名称}} — 配置说明文档

**文档编号：** DOC-008
**版本：** {{版本号}}
**创建日期：** {{创建日期}}
**最后更新：** {{更新日期}}
**面向读者：** 运维工程师、开发人员

> 本文档定义系统所有可配置参数的名称、默认值、类型和说明。部署环境信息详见 [deployment-guide.md](../deployment-guide.md) 安装部署手册。本文档不与 deployment-guide 重复定义部署环境——本文档仅列出配置项的键值定义。

---

## 配置项总览 [必填]

### 应用配置

#### 基础配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `APP_NAME` | `string` | `"{{项目名称}}"` | 是 | 应用名称，用于日志和监控标识 |
| `APP_ENV` | `string` | `"production"` | 是 | 运行环境：`development`、`staging`、`production` |
| `APP_DEBUG` | `boolean` | `false` | 是 | 调试模式开关（生产环境严禁开启） |
| `APP_PORT` | `integer` | {{端口号}} | 是 | 应用监听端口 |
| `APP_HOST` | `string` | `"0.0.0.0"` | 是 | 应用监听地址 |
| `APP_TIMEZONE` | `string` | `"Asia/Shanghai"` | 否 | 应用时区 |
| `APP_LOCALE` | `string` | `"zh-CN"` | 否 | 应用语言 |

#### 日志配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `LOG_LEVEL` | `string` | `"info"` | 是 | 日志级别：`debug`、`info`、`warn`、`error` |
| `LOG_FORMAT` | `string` | `"json"` | 是 | 日志输出格式：`json`、`text` |
| `LOG_OUTPUT` | `string` | `"stdout"` | 是 | 日志输出目标：`stdout`、`file` |
| `LOG_FILE_PATH` | `string` | `"/var/log/app/app.log"` | 否 | 日志文件路径（LOG_OUTPUT=file 时有效） |
| `LOG_MAX_SIZE` | `string` | `"100MB"` | 否 | 单个日志文件最大大小 |
| `LOG_MAX_FILES` | `integer` | `30` | 否 | 日志文件保留天数 |

> 日志级别和格式的完整规范详见 [logging-guide.md](../logging-guide.md) 日志说明文档。

---

### 数据库配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `DB_HOST` | `string` | `"127.0.0.1"` | 是 | 数据库主机地址 |
| `DB_PORT` | `integer` | {{数据库端口}} | 是 | 数据库端口 |
| `DB_DATABASE` | `string` | `"{{数据库名}}"` | 是 | 数据库名称 |
| `DB_USERNAME` | `string` | `"{{用户名}}"` | 是 | 数据库用户名 |
| `DB_PASSWORD` | `string` | - | 是 | 数据库密码（生产环境禁止使用默认值） |
| `DB_CHARSET` | `string` | `"utf8mb4"` | 否 | 数据库字符集 |
| `DB_MAX_CONNECTIONS` | `integer` | `{{连接数}}` | 否 | 最大数据库连接数 |
| `DB_MAX_IDLE_CONNS` | `integer` | `{{空闲连接数}}` | 否 | 最大空闲连接数 |
| `DB_CONN_MAX_LIFETIME` | `string` | `"1h"` | 否 | 连接最大存活时间 |
| `DB_SLOW_QUERY_THRESHOLD` | `string` | `"200ms"` | 否 | 慢查询阈值 |

> 数据库表结构和索引设计详见 [database-design-template.md](../database-design-template.md) 数据库设计文档。

---

### 缓存配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `CACHE_DRIVER` | `string` | `"{{缓存驱动}}"` | 是 | 缓存驱动：`redis`、`memcached`、`file` |
| `CACHE_HOST` | `string` | `"127.0.0.1"` | 是 | 缓存服务主机地址 |
| `CACHE_PORT` | `integer` | {{缓存端口}} | 是 | 缓存服务端口 |
| `CACHE_PASSWORD` | `string` | - | 否 | 缓存密码（如需要） |
| `CACHE_DB` | `integer` | `0` | 否 | 缓存数据库编号（Redis 适用） |
| `CACHE_PREFIX` | `string` | `"{{项目前缀}}:"` | 否 | 缓存键前缀 |
| `CACHE_DEFAULT_TTL` | `integer` | `3600` | 否 | 默认缓存过期时间（秒） |

---

### 消息队列配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `QUEUE_DRIVER` | `string` | `"{{队列驱动}}"` | 是 | 消息队列驱动：`rabbitmq`、`kafka`、`redis` |
| `QUEUE_HOST` | `string` | `"127.0.0.1"` | 是 | 消息队列主机地址 |
| `QUEUE_PORT` | `integer` | {{队列端口}} | 是 | 消息队列端口 |
| `QUEUE_USERNAME` | `string` | `"{{用户名}}"` | 是 | 消息队列用户名 |
| `QUEUE_PASSWORD` | `string` | - | 是 | 消息队列密码 |
| `QUEUE_VHOST` | `string` | `"/"` | 否 | 虚拟主机（RabbitMQ） |
| `QUEUE_RETRY_ATTEMPTS` | `integer` | `3` | 否 | 消息处理失败最大重试次数 |
| `QUEUE_RETRY_DELAY` | `integer` | `5` | 否 | 重试延迟（秒） |

---

### 安全配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `JWT_SECRET` | `string` | - | 是 | JWT 签名密钥（生产环境禁止使用默认值） |
| `JWT_TTL` | `string` | `"24h"` | 是 | Token 有效期 |
| `JWT_REFRESH_TTL` | `string` | `"168h"` | 否 | Refresh Token 有效期 |
| `CORS_ALLOWED_ORIGINS` | `string` | `"*"` | 是 | CORS 允许的域名（生产环境必须指定具体域名） |
| `RATE_LIMIT_ENABLED` | `boolean` | `true` | 否 | 是否启用 API 限流 |
| `RATE_LIMIT_MAX` | `integer` | `100` | 否 | 每分钟最大请求数 |
| `ENCRYPTION_KEY` | `string` | - | 否 | 敏感数据加密密钥 |
| `BCRYPT_ROUNDS` | `integer` | `12` | 否 | 密码哈希轮数 |

> 安全认证和权限管理的完整说明详见 [security-auth-guide.md](../security-auth-guide.md) 安全认证与权限文档。

---

### 第三方集成配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `{{SERVICE}}_API_KEY` | `string` | - | 是 | {{服务名}} API Key |
| `{{SERVICE}}_API_SECRET` | `string` | - | 是 | {{服务名}} API Secret |
| `{{SERVICE}}_BASE_URL` | `string` | `"{{第三方服务 URL}}"` | 是 | {{服务名}} Base URL |
| `{{SERVICE}}_TIMEOUT` | `integer` | `30` | 否 | {{服务名}} 请求超时（秒） |

> 第三方服务的完整列表和集成方式详见 [third-party-integration-template.md](../third-party-integration-template.md) 第三方依赖与集成说明。

---

## 按环境差异配置 [必填]

> 以下列出各环境与默认配置的差异项。部署环境的前置要求详见 [deployment-guide.md](../deployment-guide.md) 环境前提章节。

### 开发环境

| 参数名 | 值 | 说明 |
|--------|-----|------|
| `APP_ENV` | `"development"` | 开发环境 |
| `APP_DEBUG` | `true` | 开启调试模式 |
| `LOG_LEVEL` | `"debug"` | 输出所有级别日志 |
| `DB_HOST` | `"localhost"` | 本地数据库 |

### 测试/预发布环境

| 参数名 | 值 | 说明 |
|--------|-----|------|
| `APP_ENV` | `"staging"` | 测试环境 |
| `APP_DEBUG` | `false` | 关闭调试模式 |
| `LOG_LEVEL` | `"info"` | 记录 info 及以上日志 |

### 生产环境

| 参数名 | 值 | 说明 |
|--------|-----|------|
| `APP_ENV` | `"production"` | 生产环境 |
| `APP_DEBUG` | `false` | 关闭调试模式（强制） |
| `LOG_LEVEL` | `"warn"` | 仅记录警告和错误 |
| `CORS_ALLOWED_ORIGINS` | `"{{生产域名}}"` | 指定具体域名 |
| `RATE_LIMIT_ENABLED` | `true` | 启用限流 |

---

## 假设前提与待确认项 [必填]

> 以下配置项基于当前信息推断生成，部分参数名和默认值需在项目确认后更新。

| 假设/待确认 | 影响范围 | 影响说明 |
|------------|---------|---------|
| > 📌 **假设 [AS-001]** | 数据库配置 | 影响数据库连接参数和驱动选择 |
| > 📌 **假设 [AS-002]** | 缓存配置 | 影响缓存驱动选择和连接参数 |
| > ⚠️ **待确认 [TBC-001]** | 安全配置 | 影响 JWT 密钥长度、加密算法和 Token 管理策略 |

---

## 参考文档

> 本配置文档的部署环境信息来源于 [deployment-guide.md](../deployment-guide.md) 安装部署手册。
> 数据库表和索引对应于数据库配置参数，详见 [database-design-template.md](../database-design-template.md)。
> 安全配置参数对应的详细机制说明详见 [security-auth-guide.md](../security-auth-guide.md)。
> 日志配置的完整规范详见 [logging-guide.md](../logging-guide.md)。
> 第三方服务的集成配置详见 [third-party-integration-template.md](../third-party-integration-template.md)。
