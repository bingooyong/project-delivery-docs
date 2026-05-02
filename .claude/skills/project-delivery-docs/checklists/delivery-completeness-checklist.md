# 文档包完整性检查清单

> 本清单用于验证文档交付包是否完整，覆盖所有必选文档、规格文档及文档必填章节。每项检查使用 checkbox 格式。

## 14 类必选交付文档存在性检查

> 检查 `docs/delivery/` 目录下是否存在以下 14 份必须交付文档。

- [ ] `project-overview.md` 存在 — 项目概述
- [ ] `functional-spec.md` 存在 — 功能说明文档
- [ ] `high-level-design.md` 存在 — 概要设计文档
- [ ] `api-spec.md` 存在 — API 接口文档
- [ ] `database-design.md` 存在 — 数据库设计文档
- [ ] `user-manual.md` 存在 — 用户使用手册
- [ ] `deployment-guide.md` 存在 — 安装部署手册
- [ ] `configuration-guide.md` 存在 — 配置说明文档
- [ ] `operations-runbook.md` 存在 — 运维手册
- [ ] `incident-response-runbook.md` 存在 — 应急手册
- [ ] `logging-guide.md` 存在 — 日志说明文档
- [ ] `security-auth-guide.md` 存在 — 安全认证与权限文档
- [ ] `third-party-integration.md` 存在 — 第三方依赖与集成说明
- [ ] `acceptance-checklist.md` 存在 — 验收清单

## 4 份规格文档存在性检查

> 检查 `docs/delivery/spec/` 目录下是否存在以下 4 份规格文档。

- [ ] `spec/spec.md` 存在 — 项目规格文档
- [ ] `spec/requirements.md` 存在 — 功能需求文档
- [ ] `spec/design.md` 存在 — 概要设计文档（规格层）
- [ ] `spec/tasks.md` 存在 — 任务拆解文档

## 文档必填章节覆盖率检查

> 检查每份文档的关键章节是否存在且内容非空。章节定义以对应模板文件中的 `[必填]` 标注为准。

### project-overview.md

- [ ] 项目背景章节存在且内容非空
- [ ] 交付范围章节存在且内容非空
- [ ] 技术架构摘要章节存在且内容非空

### functional-spec.md

- [ ] 功能模块列表章节存在且内容非空
- [ ] 功能点详细描述章节（关联 REQ-XXX）存在且内容非空
- [ ] 功能边界说明章节存在且内容非空

### high-level-design.md

- [ ] 系统架构概述章节存在且内容非空
- [ ] 模块划分与职责描述章节存在且内容非空
- [ ] 技术选型说明章节存在且内容非空

### api-spec.md

- [ ] 接口总览章节存在且内容非空
- [ ] 接口详细定义章节（含请求/响应格式）存在且内容非空
- [ ] 错误码定义章节存在且内容非空
- [ ] 认证说明章节存在且内容非空

### database-design.md

- [ ] ER 图/表关系概述章节存在且内容非空
- [ ] 表结构详细定义章节存在且内容非空
- [ ] 索引设计章节存在且内容非空

### user-manual.md

- [ ] 系统概述章节存在且内容非空
- [ ] 用户角色说明章节存在且内容非空
- [ ] 功能操作指南章节存在且内容非空

### deployment-guide.md

- [ ] 环境要求章节存在且内容非空
- [ ] 安装步骤章节存在且内容非空
- [ ] 配置说明章节存在且内容非空
- [ ] 部署验证章节存在且内容非空

### configuration-guide.md

- [ ] 配置项总览章节存在且内容非空
- [ ] 配置项详细说明章节存在且内容非空

### operations-runbook.md

- [ ] 日常运维操作章节存在且内容非空
- [ ] 健康检查章节存在且内容非空
- [ ] 备份与恢复章节存在且内容非空

### incident-response-runbook.md

- [ ] 故障级别定义章节存在且内容非空
- [ ] 故障响应流程章节存在且内容非空
- [ ] 常见故障处理步骤章节存在且内容非空

### logging-guide.md

- [ ] 日志框架说明章节存在且内容非空
- [ ] 日志级别规范章节存在且内容非空
- [ ] 关键日志事件章节存在且内容非空

### security-auth-guide.md

- [ ] 认证机制章节存在且内容非空
- [ ] 权限模型章节存在且内容非空
- [ ] 安全配置说明章节存在且内容非空

### third-party-integration.md

- [ ] 第三方服务清单章节存在且内容非空
- [ ] 集成方式说明章节存在且内容非空

### acceptance-checklist.md

- [ ] 功能验收项章节存在且内容非空
- [ ] 文档验收项章节存在且内容非空
- [ ] 性能验收项章节存在且内容非空
- [ ] 安全验收项章节存在且内容非空

### spec/spec.md

- [ ] 项目背景章节存在且内容非空
- [ ] 业务目标章节存在且内容非空
- [ ] 功能范围章节存在且内容非空

### spec/requirements.md

- [ ] 需求列表章节（含 REQ-XXX 编号）存在且内容非空

### spec/design.md

- [ ] 系统架构概述章节存在且内容非空
- [ ] 核心接口定义章节存在且内容非空

### spec/tasks.md

- [ ] 任务列表章节（含 TASK-XXX 编号）存在且内容非空

## index.md 链接完整性检查

> 检查文档包索引 `docs/delivery/index.md` 是否完整且链接有效。

- [ ] `index.md` 文件存在
- [ ] `index.md` 包含指向 `spec/spec.md` 的链接
- [ ] `index.md` 包含指向 `spec/requirements.md` 的链接
- [ ] `index.md` 包含指向 `spec/design.md` 的链接
- [ ] `index.md` 包含指向 `spec/tasks.md` 的链接
- [ ] `index.md` 包含指向 `project-overview.md` 的链接
- [ ] `index.md` 包含指向 `functional-spec.md` 的链接
- [ ] `index.md` 包含指向 `high-level-design.md` 的链接
- [ ] `index.md` 包含指向 `api-spec.md` 的链接
- [ ] `index.md` 包含指向 `database-design.md` 的链接
- [ ] `index.md` 包含指向 `user-manual.md` 的链接
- [ ] `index.md` 包含指向 `deployment-guide.md` 的链接
- [ ] `index.md` 包含指向 `configuration-guide.md` 的链接
- [ ] `index.md` 包含指向 `operations-runbook.md` 的链接
- [ ] `index.md` 包含指向 `incident-response-runbook.md` 的链接
- [ ] `index.md` 包含指向 `logging-guide.md` 的链接
- [ ] `index.md` 包含指向 `security-auth-guide.md` 的链接
- [ ] `index.md` 包含指向 `third-party-integration.md` 的链接
- [ ] `index.md` 包含指向 `acceptance-checklist.md` 的链接
- [ ] `index.md` 中所有链接目标文件均存在（无死链）

## 检查结果汇总

| 检查类别 | 检查项总数 | 通过 | 未通过 |
|---------|-----------|------|--------|
| 14 类必选交付文档存在性 | 14 | | |
| 4 份规格文档存在性 | 4 | | |
| 文档必填章节覆盖率 | 共 18 文档，各文档对应章节数见上 | | |
| index.md 链接完整性 | 20 | | |
| **合计** | — | | |

> 📌 **假设 [AS-001]：** 本清单中每份文档的必填章节列表示例基于知识库中的通用文档模板定义。各项目应根据实际使用的模板文件（`templates/` 目录）调整必填章节列表。（信心等级：中）

> ⚠️ **待确认 [TBC-001]：** `faq.md` 为可选文档，不纳入本清单检查范围。若项目包含 FAQ 文档，需单独扩展检查项。
