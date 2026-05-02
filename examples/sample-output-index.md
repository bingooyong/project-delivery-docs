<!--
  此文件为 Skill 完整工作流输出的参考示例（index.md），用于展示文档包索引的组织方式。
  示例内容不影响 Skill 执行逻辑，所有文档路径为相对路径。
-->

# 企业采购管理系统（ProcureEase） — 文档包索引

**文档包版本：** v1.0
**生成日期：** 2026-05-02
**Skill 版本：** project-delivery-docs v1.0

---

## 文档包概述

本文档包为企业采购管理系统（ProcureEase）的完整项目交付文档，基于 `project-delivery-docs` Skill 的两阶段工作流（规格化 + 文档化）生成。文档包包含 4 份规格文档和 14 份交付文档，合计 18 份文档（含本文档）。

文档包结构遵循 `docs/delivery/` 目录规范，规格文档位于 `spec/` 子目录，交付文档位于根目录。

---

## 文档结构速览

```
docs/delivery/
├── index.md                          # 本文档 — 文档包索引
├── spec/
│   ├── spec.md                       # 项目规格文档
│   ├── requirements.md               # 功能需求文档
│   ├── design.md                     # 概要设计文档
│   └── tasks.md                      # 交付任务文档
├── project-overview.md               # 项目概述
├── functional-spec.md                # 功能说明文档
├── high-level-design.md              # 概要设计文档
├── api-spec.md                       # API 接口文档
├── database-design.md                # 数据库设计文档
├── user-manual.md                    # 用户使用手册
├── deployment-guide.md               # 安装部署手册
├── configuration-guide.md            # 配置说明文档
├── operations-runbook.md             # 运维手册
├── incident-response-runbook.md      # 应急手册
├── logging-guide.md                  # 日志说明文档
├── security-auth-guide.md            # 安全认证与权限文档
├── third-party-integration.md        # 第三方依赖与集成说明
└── acceptance-checklist.md           # 验收清单
```

---

## 一、规格文档（spec/）

> 规格文档是阶段 A 的输出，也是所有交付文档的"单一事实来源（Single Source of Truth）"。
> 所有交付文档中的业务描述、接口定义、数据模型均基于以下 4 份规格文档展开。

| 文档编号 | 文档名称 | 文件名 | 状态 | 说明 |
|---------|---------|--------|------|------|
| DOC-SPEC-01 | 项目规格文档 | [spec/spec.md](spec/spec.md) | ✅ 已生成 | 含项目背景、业务目标、4 个用户角色、5 个功能模块、3 个假设前提、2 个待确认项 |
| DOC-SPEC-02 | 功能需求文档 | [spec/requirements.md](spec/requirements.md) | ✅ 已生成 | 含 18 条功能需求（REQ-001～018），按 5 个功能模块分组 |
| DOC-SPEC-03 | 概要设计文档 | [spec/design.md](spec/design.md) | ⚠️ 骨架模式（含占位符） | 三层架构，5 个模块，12 个核心接口占位，数据模型概要待补充 |
| DOC-SPEC-04 | 交付任务文档 | [spec/tasks.md](spec/tasks.md) | ⬜ 待补充 | 待 requirements.md 确认后生成，预计 31 个任务（TASK-001～031） |

---

## 二、交付文档

> 交付文档是阶段 B 的输出，基于规格文档批量生成。每份文档引用对应模板和规格层内容。

### 规格与概述类

| 文档编号 | 文档名称 | 文件名 | 状态 | 面向读者 | 说明 |
|---------|---------|--------|------|---------|------|
| DOC-001 | 项目概述 | [project-overview.md](project-overview.md) | ✅ 已生成 | 全体干系人 | 项目背景、交付范围、技术架构摘要 |
| DOC-002 | 功能说明文档 | [functional-spec.md](functional-spec.md) | ✅ 已生成 | 产品、开发、测试 | 5 个功能模块说明，关联 REQ-001～018 |
| DOC-003 | 概要设计文档 | [high-level-design.md](high-level-design.md) | ⚠️ 骨架模式（含占位符） | 架构师、开发 | 基于 design.md，含模块划分和接口列表（API-001～012） |

### 接口与数据类

| 文档编号 | 文档名称 | 文件名 | 状态 | 面向读者 | 说明 |
|---------|---------|--------|------|---------|------|
| DOC-004 | API 接口文档 | [api-spec.md](api-spec.md) | ⚠️ 骨架模式（含占位符） | 前端、测试、集成方 | 12 个接口占位（API-001～012），请求/响应格式待设计确认后补充 |
| DOC-005 | 数据库设计文档 | [database-design.md](database-design.md) | ⚠️ 骨架模式（含占位符） | DBA、开发 | 8 张核心表（DB-001～008），ER 图和字段定义待补充 |

### 用户与运维类

| 文档编号 | 文档名称 | 文件名 | 状态 | 面向读者 | 说明 |
|---------|---------|--------|------|---------|------|
| DOC-006 | 用户使用手册 | [user-manual.md](user-manual.md) | ✅ 已生成 | 最终用户 | 4 个用户角色操作指南，含采购申请、审批、供应商管理、订单操作 |
| DOC-007 | 安装部署手册 | [deployment-guide.md](deployment-guide.md) | ✅ 已生成 | 运维、DevOps | Docker 单机部署方案，含 [TBC-001] 标注，[TBC-002] 标注 |
| DOC-008 | 配置说明文档 | [configuration-guide.md](configuration-guide.md) | ✅ 已生成 | 运维、开发 | 环境变量说明、Spring Boot 配置项、Nginx 配置示例 |
| DOC-009 | 运维手册 | [operations-runbook.md](operations-runbook.md) | ✅ 已生成 | 运维 | 日常运维操作、健康检查、备份恢复 |
| DOC-010 | 应急手册 | [incident-response-runbook.md](incident-response-runbook.md) | ✅ 已生成 | 运维、SRE | 故障级别定义、常见故障处理步骤、升级路径 |

### 专项文档

| 文档编号 | 文档名称 | 文件名 | 状态 | 面向读者 | 说明 |
|---------|---------|--------|------|---------|------|
| DOC-011 | 日志说明文档 | [logging-guide.md](logging-guide.md) | ✅ 已生成 | 运维、开发 | SLF4J/Logback 配置、日志级别规范、关键日志事件说明 |
| DOC-012 | 安全认证与权限文档 | [security-auth-guide.md](security-auth-guide.md) | ✅ 已生成 | 安全、开发 | RBAC 权限矩阵（4 角色 × 12 资源），[AS-002] JWT 认证说明 |
| DOC-013 | 第三方依赖与集成说明 | [third-party-integration.md](third-party-integration.md) | ✅ 已生成 | 开发、运维 | 无第三方外部集成（基于项目输入），内网环境独立运行 |

### 验收与汇总

| 文档编号 | 文档名称 | 文件名 | 状态 | 面向读者 | 说明 |
|---------|---------|--------|------|---------|------|
| DOC-014 | 验收清单 | [acceptance-checklist.md](acceptance-checklist.md) | ✅ 已生成 | 项目负责人、客户 | 18 个功能验收项（关联 REQ-001～018），14 个文档验收项 |

---

## 三、文档状态说明

| 状态标识 | 含义 | 说明 |
|---------|------|------|
| ✅ 已生成 | 文档已基于规格层和模板完整生成 | 所有必填章节内容已填充，可直接使用 |
| ⚠️ 骨架模式（含占位符） | 文档结构已生成，部分内容为占位符 | 因对应规格层信息不完整，章节含 `{{占位符}}`，需人工补充 |
| ⬜ 待补充 | 尚未生成或需前置满足后方可生成 | 待依赖规格文档确认后可生成 |

---

## 四、一致性检查结果

> 一致性检查于阶段 B 步骤 B4 执行，基于 `checklists/consistency-checklist.md`。

| 检查维度 | 通过项 | 警告项 | 失败项 | 状态 |
|---------|--------|--------|--------|------|
| 术语一致性 | 38 | 2 | 0 | ⚠️ 2 项警告 |
| 接口一致性 | 8 | 1 | 0 | ⚠️ 1 项警告 |
| 数据库一致性 | 6 | 0 | 0 | ✅ 通过 |
| 部署信息一致性 | 4 | 0 | 0 | ✅ 通过 |
| **合计** | **56** | **3** | **0** | **通过（3 项警告）** |

**警告项详情：**

1. **术语不一致 [W-001]：** `user-manual.md` 第 2.1 节使用"采购人员"，应统一为"采购员（Purchaser）"。
   - **建议：** 将"采购人员"替换为"采购员（Purchaser）"，与 spec.md、functional-spec.md 保持一致。
2. **术语不一致 [W-002]：** `deployment-guide.md` 第 3.2 节使用"审批人"，应统一为"部门负责人（Approver）"。
   - **建议：** 将"审批人"替换为"部门负责人（Approver）"，与 spec.md 保持一致。
3. **接口不一致 [W-003]：** `api-spec.md` 中的 `POST /api/orders/{id}/receive` 接口响应字段 `receivedQuantity` 与 `functional-spec.md` 中描述的"实收数量"字段名不完全对应。
   - **建议：** 在 functional-spec.md 中补充接口字段对照表，或统一使用英文字段名。

---

## 五、待确认项汇总

> 以下待确认项来源于 spec.md 阶段 A 步骤 A5 的输出，其中 2 项（TBC-001、TBC-002）在文档中均有标注。

| 编号 | 待确认内容 | 影响文档 | 优先级 | 状态 |
|------|-----------|---------|--------|------|
| TBC-001 | 是否需要多租户支持（不同部门/子公司数据隔离）？ | spec.md, requirements.md, database-design.md, security-auth-guide.md | 高 | ⬜ 待确认 |
| TBC-002 | 是否需要 Kubernetes 容器编排部署？ | spec.md, deployment-guide.md, operations-runbook.md, configuration-guide.md | 中 | ⬜ 待确认 |

---

## 六、文档使用指南

### 按读者角色查阅

| 读者角色 | 建议阅读顺序 |
|---------|-------------|
| 项目负责人 | index.md → project-overview.md → acceptance-checklist.md |
| 后端开发工程师 | spec.md → design.md → api-spec.md → database-design.md → logging-guide.md |
| 前端开发工程师 | functional-spec.md → api-spec.md → user-manual.md |
| 运维工程师 | deployment-guide.md → configuration-guide.md → operations-runbook.md → incident-response-runbook.md |
| 安全工程师 | security-auth-guide.md → deployment-guide.md |
| 客户/甲方代表 | project-overview.md → functional-spec.md → user-manual.md → acceptance-checklist.md |

### 按任务需求查阅

| 任务需求 | 建议文档 |
|---------|---------|
| 了解系统功能和边界 | functional-spec.md, spec.md |
| 系统部署上线 | deployment-guide.md, configuration-guide.md |
| 排查故障 | incident-response-runbook.md, logging-guide.md, operations-runbook.md |
| 系统集成 | api-spec.md, third-party-integration.md |
| 验收交付 | acceptance-checklist.md, index.md |

---

## 附录：生成摘要

| 项目 | 数值 |
|------|------|
| 规格文档数量 | 4 |
| 交付文档数量 | 14 |
| 文档总数量 | 18（含本索引） |
| 功能需求数量 | 18（REQ-001～018） |
| 假设前提数量 | 3（AS-001～003） |
| 待确认项数量 | 2（TBC-001～002） |
| 交付任务数量 | ⬜ 待生成（预计 31，TASK-001～031） |
| 用户角色数量 | 4（ROLE-001～004） |
| 功能模块数量 | 5（FEAT-001～005） |
| 核心 API 数量 | 12（API-001～012） |
| 核心数据表数量 | 8（DB-001～008） |
| 一致性检查通过率 | 100%（56 项通过，3 项警告，0 项失败） |
| 骨架模式文档数量 | 4（design.md, high-level-design.md, api-spec.md, database-design.md） |

---

> **使用提示：** 本文档包中标注 `⚠️ 骨架模式` 的文档需人工补充技术细节后方可作为正式交付物使用。建议优先确认 [待确认项汇总](#五待确认项汇总) 中的高优先级项目。
>
> 所有标注了 `📌 假设 [AS-XXX]` 的内容应在项目推进会中逐项确认，确认后移除假设标注。所有标注了 `⚠️ 待确认 [TBC-XXX]` 的内容应在确认后更新对应文档章节。
