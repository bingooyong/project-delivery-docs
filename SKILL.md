---
name: project-delivery-docs
description: 以规格驱动方式将项目信息结构化为 spec/requirements/design/tasks 四层规格，再批量生成 14 类完整交付文档。适用场景：项目验收交付、建立规格基线、补齐历史文档。触发关键词：交付文档、文档包、验收文档、项目文档、规格文档。
license: MIT
compatibility: claude-code
metadata:
  version: "1.0.0"
  type: workflow
---

# Skill: project-delivery-docs

**版本：** v1.0
**类型：** 工作流型 Skill（Workflow Skill）
**语言：** 中文（技术术语保留英文原文，首次出现时附中英文对照）

## 1. Skill 目标

以规格驱动（Spec-Driven）方式解决项目交付文档格式混乱、遗漏关键文档、缺乏规格层追溯的问题。工作流分两阶段串行执行：阶段 A 将原始项目信息结构化为 spec / requirements / design / tasks 四层规格文档；阶段 B 基于规格层批量生成 14 份必选交付文档 + 1 份可选 FAQ，并内置一致性检查和验收清单机制。最终输出可直接作为正式项目交付文档包提交。

## 2. 适用场景

| 场景编号 | 场景描述 |
|---------|---------|
| SC-01 | 项目开发完成，准备向客户提交验收文档包 |
| SC-02 | 项目立项阶段，快速建立规格基线 |
| SC-03 | 老项目补齐历史缺失的交付文档 |
| SC-04 | 多模块项目需要保证各模块文档术语和接口一致 |
| SC-05 | 新团队成员接手项目，需完整文档供上手参考 |
| SC-06 | 项目信息尚不完整，需先建骨架再逐步补充 |

## 3. 不适用场景

- 单一文档请求（如"写一个 README"）-- 直接处理，不触发本 Skill
- 纯代码生成任务 -- 本 Skill 仅输出 Markdown 文档
- 文档发布到外部平台（Confluence / Notion / Wiki）-- 不在本版本范围
- 纯 UI/UX 设计文档（如 Figma 原型说明）

## 4. 触发条件与自动应用

**触发条件：** 用户消息中出现以下任一关键词或输入模式时触发：
- 明确要求"生成项目交付文档"、"生成文档包"、"写项目文档"、"整理交付文档"
- 提及"验收文档"、"规格文档"、"交付物"、"项目要验收了"
- 提供项目描述并明确引用 `project-delivery-docs` Skill
- 提供项目信息并要求"先生成规格再生成文档"

**自动应用条件：** 用户描述完整项目（含项目名称和功能模块）并请求文档时，可直接触发阶段 A。

**不触发条件：** 用户仅需帮助修改现有文档的某个段落，或仅需代码层面的帮助。

## 5. 输入要求

**最小必填：** 项目名称（`{{项目名称}}`）。若仅有项目名称，将进入骨架模式生成。

**建议输入（提供后可显著提升文档质量）：**
- 业务背景与目标、目标用户角色
- 核心功能模块列表（≥ 3 个）
- 技术栈（语言、框架、数据库、中间件）
- 部署环境（云平台、容器化方案）
- API 端点列表或 OpenAPI 片段
- 数据库表结构或 DDL
- 安全要求（认证方式、权限模型）
- 第三方集成依赖

**可选参数：**

| 参数名 | 默认值 | 说明 |
|--------|--------|------|
| `--docs` | 全部 14 类 | 指定生成的文档子集 |
| `--output-dir` | `docs/delivery/` | 指定输出目录 |
| `--include-faq` | `false` | 是否生成 FAQ |
| `--merge-strategy` | `ask` | 文档已存在时的策略（ask / overwrite / merge）|

## 6. 输出目标

**规格文档（`docs/delivery/spec/`）：**

| 文件 | 说明 |
|------|------|
| `spec.md` | 项目规格文档（背景、目标、功能范围、假设前提、待确认项）|
| `requirements.md` | 功能需求文档（REQ-XXX 编号，含优先级和验收条件）|
| `design.md` | 概要设计文档（架构、模块、接口定义、数据模型）|
| `tasks.md` | 任务拆解文档（TASK-XXX 编号，关联 REQ-XXX）|

**交付文档（`docs/delivery/`）：** 14 份必选文档 + `index.md` + 1 份可选 `faq.md` + 一致性检查报告。

完整输出目录结构详见需求文档 §8.2.2。文档编号体系：REQ-/AS-/TBC-/TASK-/DOC-/API-/DB-（详见需求文档 §8.2.4）。

## 7. 阶段 A：规格驱动结构化（9 步）

阶段 A 目标：将用户原始输入转化为四层规格文档，不依赖阶段 B。

### A1. 项目输入接收与解析
接收用户自然语言或结构化输入，解析为结构化字段。不强制输入格式，允许信息零散。若输入为空或极少，生成最小骨架并标注所有字段为待确认项。

### A2. 已知信息提炼
按 9 类信息类别提炼已知信息：项目背景、业务目标、用户角色、功能范围、技术架构、数据结构、集成依赖、部署约束、安全要求。确定性高的标记为"已知"，模糊的标记为"推断"。

### A3. 缺失信息识别
对照 `templates/spec-template.md` 的必要字段，分级输出：
- **关键缺失项**：影响核心文档生成
- **次要缺失项**：影响补充类文档，可用占位符代替
- **可选项**：对应可选文档（如 FAQ）

若缺失项超过 50%，输出高风险警告但不阻断工作流。

### A4. 假设前提生成
针对关键缺失项生成合理假设，信心等级分三级：
- **高**：行业通用做法（如"Web 应用假设使用 JWT 认证"）
- **中**：基于上下文推断（如"从功能描述推断需要消息队列"）
- **低**：纯猜测，必须确认

标注格式：`> 📌 **假设 [AS-XXX]：** 假设内容。实际方式待项目确认后更新。`

所有假设必须在后续文档中明确标注，不得以确定性语气呈现。

### A5. 待确认项汇总
合并关键缺失项和低信心假设，生成结构化待确认项表：
```
> ⚠️ **待确认 [TBC-XXX]：** 待确认的问题描述。
```
按影响文档范围和优先级（高/中/低）排序，以问题形式表达。

### A6. 生成 spec.md
使用 `templates/spec-template.md`。填充已知信息，标注假设 `[AS-XXX]` 和待确认 `[TBC-XXX]`。包含：项目背景、业务目标、用户角色与权限、功能范围（In Scope / Out of Scope）、非功能要求、假设前提汇总、待确认项汇总。

### A7. 生成 requirements.md
使用 `templates/requirements-template.md`。将功能范围展开为结构化功能需求，每条含：REQ-XXX 编号、描述、优先级（P0/P1/P2）、相关用户角色、验收条件。

### A8. 生成 design.md
使用 `templates/design-template.md`。包含：系统架构概述（分层描述）、主要模块划分、核心接口定义列表、数据模型概要、集成点说明。若技术架构信息缺失，生成通用三层架构骨架并标注待确认。

### A9. 生成 tasks.md
使用 `templates/tasks-template.md`。将每条需求拆解为 1~N 个任务，赋予 TASK-XXX 编号并关联 REQ-XXX，默认状态：待开发。

## 8. 阶段 B：交付文档生成（6 步）

阶段 B 目标：基于阶段 A 规格文档，批量生成 14+1 类交付文档。

### B1. 文档全集目录规划
输出文档规划表（DOC-001~DOC-015），含文档编号、名称、文件名、面向读者、生成状态，供用户确认。

### B2. 统一术语体系建立
基于 `assets/terminology-glossary.md` 和项目输入，建立项目级统一术语表：业务实体名称统一（中英文对照格式：`中文名称（EnglishName）`）、模块名称统一、状态值定义统一、API 端点命名规范统一。该术语表贯穿所有文档生成过程。

### B3. 逐份生成交付文档
按以下 7 批次顺序生成，每份文档引用对应模板和规格层内容。信息缺失处标注 `[待补充 - TBC-XXX]`，引用假设处标注 `[基于假设 AS-XXX]`。

**批次 1（依赖 spec.md）：** `project-overview.md`、`deployment-guide.md`
**批次 2（依赖 design.md）：** `high-level-design.md`、`api-spec.md`、`database-design.md`、`logging-guide.md`
**批次 3（依赖 requirements.md）：** `functional-spec.md`、`user-manual.md`
**批次 4（依赖 deployment-guide.md）：** `configuration-guide.md`、`operations-runbook.md`
**批次 5（依赖 operations-runbook.md）：** `incident-response-runbook.md`
**批次 6（依赖 spec.md，专项）：** `security-auth-guide.md`、`third-party-integration.md`
**批次 7（汇总，依赖 requirements.md + tasks.md）：** `acceptance-checklist.md`、`faq.md`（可选）、`index.md`

### B4. 一致性检查
所有文档生成完成后，调用 `checklists/consistency-checklist.md`，按 4 维度执行检查：
- **术语一致性**：相同概念在各文档中使用相同名称（40 项检查）
- **接口一致性**：api-spec.md 中的接口与 functional-spec.md、high-level-design.md 一致
- **数据库一致性**：database-design.md 与 api-spec.md 请求/响应格式一致
- **部署一致性**：deployment-guide.md 与 operations-runbook.md、configuration-guide.md 一致

输出检查报告，标注通过项、警告项和失败项。发现不一致时输出具体修正建议。

### B5. 缺失信息汇总
汇总所有文档中的 `[待补充]` 标注，生成统一的文档缺失信息报告。

### B6. 验收清单输出
调用 `checklists/acceptance-checklist.md`，生成项目级验收清单，包含文档完整性、各文档关键章节覆盖率、一致性检查结果、未解决待确认项。

## 9. 模板调用规则

| 文档类型 | 调用模板 |
|---------|---------|
| spec.md | `templates/spec-template.md` |
| requirements.md | `templates/requirements-template.md` |
| design.md | `templates/design-template.md` |
| tasks.md | `templates/tasks-template.md` |
| project-overview.md | `templates/project-overview-template.md` |
| functional-spec.md | `templates/functional-spec-template.md` |
| high-level-design.md | `templates/high-level-design-template.md` |
| api-spec.md | `templates/api-spec-template.md` |
| database-design.md | `templates/database-design-template.md` |
| user-manual.md | `templates/user-manual-template.md` |
| deployment-guide.md | `templates/deployment-guide-template.md` |
| configuration-guide.md | `templates/configuration-guide-template.md` |
| operations-runbook.md | `templates/operations-runbook-template.md` |
| incident-response-runbook.md | `templates/incident-response-runbook-template.md` |
| logging-guide.md | `templates/logging-guide-template.md` |
| security-auth-guide.md | `templates/security-auth-guide-template.md` |
| third-party-integration.md | `templates/third-party-integration-template.md` |
| acceptance-checklist.md | `templates/acceptance-checklist-template.md` |
| faq.md | `templates/faq-template.md` |

共 19 行映射。若模板文件缺失，降级使用内置通用模板，并记录警告。

## 10. 一致性检查规则

- **执行时机：** 阶段 B 所有文档生成完成后（B4 步骤）
- **检查范围：** 术语 / 接口 / 数据库 / 部署 4 维度
- **调用清单：** `checklists/consistency-checklist.md`
- **输出格式：** 检查报告（通过 / 警告 / 失败），含具体不一致项的文件名、章节和修正建议
- **严重不一致处理：** 核心概念名称不同输出高优先级警告；格式差异输出低优先级提示

## 11. 缺失信息处理规则

优先级链（按顺序执行，禁止终止）：

```
提炼已知 → 自动假设（信心等级 高/中/低）→ 生成 TBC → 骨架模式继续
```

**标注规范：**
- 假设标注：`> 📌 **假设 [AS-XXX]：** 假设内容。实际方式待项目确认后更新。`
- 待确认标注：`> ⚠️ **待确认 [TBC-XXX]：** 待确认的问题描述。`

**强制规则：**
- 所有基于假设的内容必须标注，不得以确定性语气呈现
- 信心等级为"低"的假设强制列入待确认项
- 待确认项以问题形式表达（"是否...？"）
- 即使所有字段均为推断性，也不终止工作流，生成骨架 + 输出提示建议用户补充信息

编号体系：`AS-001`（3 位）、`TBC-001`（3 位），全局唯一不重复。

## 12. 失败处理规则

| 失败类型 | 处理策略 |
|---------|---------|
| 阶段 A 关键失败（spec.md 无法生成）| **暂停**，请求用户补充必要信息后继续 |
| 阶段 A 非关键失败（单步骤异常）| 记录失败原因，降级处理，继续后续步骤 |
| 阶段 B 单文档生成失败 | **跳过**该文档，继续生成其余文档，在最终报告中标注失败项和原因 |
| 模板加载失败 | 降级使用内置通用模板，记录警告 |
| 一致性检查发现不一致 | 标注不一致项，输出修正建议，不阻断工作流 |

所有失败项在最终报告中汇总，含步骤编号、失败原因、建议修复措施。

## 13. 增量更新规则

用户补充信息后，仅重新生成受影响文档，不重新生成全部。

**信息变化影响矩阵：**

| 变化类型 | 必须重生成 | 建议联动检查 |
|---------|-----------|-------------|
| API 信息变化 | api-spec, functional-spec | high-level-design, acceptance-checklist |
| 数据库结构变化 | database-design, api-spec | high-level-design, configuration-guide |
| 部署环境变化 | deployment-guide, configuration-guide | operations-runbook, incident-response-runbook |
| 安全认证变化 | security-auth-guide | api-spec, deployment-guide, configuration-guide |
| 第三方集成变化 | third-party-integration | deployment-guide, configuration-guide, incident-response-runbook |
| 功能需求变化 | requirements, functional-spec, tasks | user-manual, acceptance-checklist, api-spec |

**重生成策略：**
- **覆盖（Overwrite）：** 全文替换，用于文档从未被手动编辑的情况
- **差异合并（Merge）：** 章节级替换（默认策略），保留用户手动编辑的章节

若无法判断影响范围，提示用户指定需更新的文档列表。

## 14. 示例触发语句

1. "帮我基于以下项目信息生成完整的项目交付文档包：[粘贴项目描述]"
2. "我的项目要做验收了，请使用 project-delivery-docs skill 生成所有交付文档"
3. "先帮我把项目结构化为 spec/requirements/design/tasks，然后生成文档包"
4. "项目信息可能不完整，请先生成文档骨架，并告诉我哪些信息需要补充"
5. "我已经有了 spec.md，请跳过阶段 A 直接生成交付文档"
6. "API 信息更新了，请只重新生成 api-spec.md 和相关联的文档"

## 资产路径速查

| 类别 | 路径 | 数量 |
|------|------|------|
| 模板 | `templates/*.md` | 19 |
| 检查清单 | `checklists/*.md` | 3 |
| 验证脚本 | `scripts/validate-doc-structure.sh` | 1 |
| 术语表 | `assets/terminology-glossary.md` | 1 |
| 示例（待创建）| `examples/*.md` | 由 Task 2.2 创建 |

## 内容下沉原则

- 格式性内容（文档章节结构、占位符）→ `templates/`，SKILL.md 仅引用路径
- 检查性内容（检查项列表）→ `checklists/`，SKILL.md 仅引用路径
- 参考性内容（示例输入/输出）→ `examples/`，SKILL.md 仅引用路径
- 自动化执行内容（验证脚本）→ `scripts/`，SKILL.md 仅引用路径
- 留在 SKILL.md：工作流执行逻辑、规则判断、模板调用指令、失败处理策略
