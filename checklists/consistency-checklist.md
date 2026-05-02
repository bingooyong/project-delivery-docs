# 文档间一致性检查清单

> 本清单用于在阶段 B 文档生成完成后，验证所有交付文档之间的术语、接口、数据库、部署信息是否一致。
> 每项检查使用 checkbox 格式，结果可标记为通过/未通过/不适用。

## 术语一致性

> 检查关键业务术语在各文档中的使用是否一致。相同概念在所有文档中必须使用相同的中英文名称。

- [ ] 检查 `functional-spec.md` 与 `api-spec.md` 中对同一业务实体的命名是否一致（如"用户"在 functional-spec 中称为"用户（User）"，在 api-spec 中不得称为"账户"或"Member"）
- [ ] 检查 `functional-spec.md` 与 `user-manual.md` 中对功能模块的命名是否一致（如"采购申请"模块在 user-manual 中不得改称"采购请求"）
- [ ] 检查 `api-spec.md` 与 `database-design.md` 中对同一实体的命名是否一致（如 api-spec 中的 `user` 资源对应 database-design 中的 `user` 表，不得出现 `member` 表）
- [ ] 检查 `high-level-design.md` 与 `deployment-guide.md` 中对服务/模块的命名是否一致（如 high-level-design 中的"订单服务"在 deployment-guide 中不得改称"交易服务"）
- [ ] 检查 `operations-runbook.md` 与 `deployment-guide.md` 中对环境名称的命名是否一致（如生产环境统一称为"生产环境（Production）"，不得出现"正式环境"）
- [ ] 检查 `security-auth-guide.md` 与 `functional-spec.md` 中对角色名称的命名是否一致（如"系统管理员（Admin）"在安全文档中不得改称"超级管理员"）
- [ ] 检查 `configuration-guide.md` 与 `operations-runbook.md` 中对配置项名称的引用是否一致（如配置项键名不得在不同文档中使用不同大小写）
- [ ] 检查 `third-party-integration.md` 与 `functional-spec.md` 中对第三方服务名称的命名是否一致
- [ ] 检查 `logging-guide.md` 与 `operations-runbook.md` 中对日志级别定义的描述是否一致
- [ ] 检查 `incident-response-runbook.md` 与 `operations-runbook.md` 中对故障级别的定义是否一致（如 P0/P1/P2 级别的定义标准）

## 接口一致性

> 检查 `api-spec.md` ↔ `functional-spec.md` ↔ `high-level-design.md` 之间的接口定义对应关系。

- [ ] 检查 `api-spec.md` 中每个接口端点（API-XXX-XXX）是否在 `functional-spec.md` 中有对应的功能描述
- [ ] 检查 `functional-spec.md` 中描述的核心功能操作是否在 `api-spec.md` 中有对应的接口端点
- [ ] 检查 `api-spec.md` 中的接口请求/响应格式是否与 `high-level-design.md` 中的接口定义章节一致
- [ ] 检查 `api-spec.md` 中的 HTTP 方法（GET/POST/PUT/DELETE）是否与 `functional-spec.md` 中描述的操作语义一致（如"查询"对应 GET，"创建"对应 POST）
- [ ] 检查 `api-spec.md` 中的认证说明是否与 `security-auth-guide.md` 中的认证机制一致（如同样使用 JWT Bearer Token 认证）
- [ ] 检查 `api-spec.md` 中的错误码定义是否与 `operations-runbook.md` 中引用的错误码一致
- [ ] 检查 `api-spec.md` 中的分页、排序参数格式在各接口中是否统一
- [ ] 检查 `third-party-integration.md` 中描述的外部 API 调用是否在 `api-spec.md` 中有对应的内部接口（如需回调的外部接口）
- [ ] 检查 `high-level-design.md` 中的集成点描述是否与 `api-spec.md` 中的对外接口列表对应
- [ ] 检查 `user-manual.md` 中引用的操作是否在 `api-spec.md` 中有对应的后端接口支撑

## 数据库一致性

> 检查 `database-design.md` 中的表字段与 `api-spec.md` 中的请求/响应字段是否对应。

- [ ] 检查 `database-design.md` 中每张核心表（DB-XXX）的主键字段名是否在 `api-spec.md` 的响应数据中一致体现
- [ ] 检查 `database-design.md` 中表的必填字段是否在 `api-spec.md` 的创建（POST）请求体中均有对应字段
- [ ] 检查 `api-spec.md` 响应体中的字段名与 `database-design.md` 中对应该表的字段名是否使用一致的命名风格（如统一使用 snake_case 或 camelCase）
- [ ] 检查 `database-design.md` 中的字段类型（varchar/integer/timestamp 等）是否与 `api-spec.md` 中对应字段的数据类型（string/number/date-time）语义匹配
- [ ] 检查 `high-level-design.md` 中的数据模型概要是否与 `database-design.md` 中的表结构概览一致
- [ ] 检查 `database-design.md` 中的枚举字段定义是否与 `api-spec.md` 中对应字段的枚举值一致
- [ ] 检查 `database-design.md` 中的外键关联关系是否在 `api-spec.md` 的嵌套/关联资源中有体现
- [ ] 检查 `database-design.md` 中的索引设计是否与 `api-spec.md` 中的查询参数（WHERE 条件字段）对应
- [ ] 检查 `configuration-guide.md` 中的数据库连接配置项是否与 `database-design.md` 中描述的数据库类型一致
- [ ] 检查 `deployment-guide.md` 中的数据库初始化/迁移描述是否与 `database-design.md` 中的 DDL 设计对应

## 部署一致性

> 检查 `deployment-guide.md` ↔ `operations-runbook.md` ↔ `configuration-guide.md` 之间的部署信息一致性。

- [ ] 检查 `deployment-guide.md` 中的环境列表（开发/测试/预发布/生产）是否与 `operations-runbook.md` 中的运维环境列表一致
- [ ] 检查 `deployment-guide.md` 中的服务端口号是否与 `configuration-guide.md` 中的端口配置项一致
- [ ] 检查 `deployment-guide.md` 中的容器化方案（如 Docker/镜像版本）是否与 `operations-runbook.md` 中引用的容器管理命令一致
- [ ] 检查 `deployment-guide.md` 中的外部依赖（数据库、缓存、消息队列）版本/类型是否与 `configuration-guide.md` 中的连接配置项一致
- [ ] 检查 `configuration-guide.md` 中每个配置项的环境变量名是否在 `deployment-guide.md` 的环境变量说明中有定义
- [ ] 检查 `operations-runbook.md` 中的健康检查端点是否与 `deployment-guide.md` 中配置的健康检查路径一致
- [ ] 检查 `operations-runbook.md` 中的备份路径/策略是否与 `deployment-guide.md` 中的数据目录挂载配置一致
- [ ] 检查 `incident-response-runbook.md` 中引用的监控/告警配置是否与 `operations-runbook.md` 中的监控指标定义一致
- [ ] 检查 `deployment-guide.md` 中的 TLS/证书配置说明是否与 `security-auth-guide.md` 中的传输安全描述一致
- [ ] 检查 `deployment-guide.md` 中的回滚步骤是否与 `incident-response-runbook.md` 中的回滚操作流程一致

## 检查结果汇总

| 维度 | 检查项总数 | 通过 | 未通过 | 不适用 |
|------|-----------|------|--------|--------|
| 术语一致性 | 10 | | | |
| 接口一致性 | 10 | | | |
| 数据库一致性 | 10 | | | |
| 部署一致性 | 10 | | | |
| **合计** | **40** | | | |

> ⚠️ **待确认 [TBC-001]：** 以上检查项数量为模板默认值。实际项目中可根据文档范围和项目复杂度调整各维度检查项数量。
