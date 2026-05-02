# project-delivery-docs（项目交付文档生成器） — 配置说明文档

**文档编号：** DOC-008
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 开发人员、Skill 维护者

> 本文档定义 Skill 所有可配置参数的名称、默认值、类型和说明。部署环境信息详见 [deployment-guide.md](deployment-guide.md)。project-delivery-docs 作为 Claude Code Skill，没有传统应用的数据库/缓存/消息队列配置。

---

## 配置项总览 [必填]

### Skill 运行参数

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| `--docs` | `string` | 全部 14 类 | 否 | 指定生成的文档子集，逗号分隔。可用值：`project-overview`, `functional-spec`, `high-level-design`, `api-spec`, `database-design`, `user-manual`, `deployment-guide`, `configuration-guide`, `operations-runbook`, `incident-response-runbook`, `logging-guide`, `security-auth-guide`, `third-party-integration`, `acceptance-checklist` |
| `--output-dir` | `string` | `docs/delivery/` | 否 | 文档输出目录，相对于当前工作目录 |
| `--include-faq` | `boolean` | `false` | 否 | 是否生成 FAQ（`faq.md`） |
| `--merge-strategy` | `string` | `ask` | 否 | 文档已存在时的处理策略：`ask`（询问）/ `overwrite`（覆盖）/ `merge`（差异合并） |

---

### 输出格式配置

| 参数名 | 类型 | 默认值 | 必填 | 说明 |
|--------|------|--------|------|------|
| 输出格式 | `string` | `markdown` | 固定 | 当前仅支持 Markdown（`.md`） |
| 编码 | `string` | `UTF-8` | 固定 | 所有输出文件编码 |
| 行尾 | `string` | `LF` | 固定 | Unix 风格换行 |
| 文件命名 | `string` | `kebab-case` | 固定 | 全小写连字符 |

---

### 编号体系配置

| 编号前缀 | 格式 | 说明 |
|---------|------|------|
| REQ- | REQ-001（3 位） | 功能需求编号 |
| AS- | AS-001（3 位） | 假设前提编号 |
| TBC- | TBC-001（3 位） | 待确认项编号 |
| TASK- | TASK-001（3 位） | 交付任务编号 |
| DOC- | DOC-001（3 位） | 文档编号 |
| API- | API-XXX-001 | 接口编号（模块前缀-3 位） |
| DB- | DB-001（3 位） | 数据库表编号（无传统数据库时使用 ENT- 替代） |

---

### 标注格式配置

| 标注类型 | 格式 | 示例 |
|---------|------|------|
| 假设标注 | `> 📌 **假设 [AS-XXX]：** 假设内容。实际方式待项目确认后更新。` | `AS-001` |
| 待确认标注 | `> ⚠️ **待确认 [TBC-XXX]：** 待确认的问题描述。` | `TBC-001` |
| 检查清单 | `- [ ] 检查项描述`（checkbox 格式） | `- [ ] 所有容器运行状态正常` |
| 章节标注 | `## 章节名 [必填]` 或 `## 章节名 [可选]` | `## 项目背景 [必填]` |

---

### 信心等级配置

| 等级 | 含义 | 判断标准 |
|------|------|---------|
| 高 | 正确的可能性很高 | 行业通用做法 |
| 中 | 需要确认 | 基于上下文推断 |
| 低 | 必须确认后使用 | 纯猜测，强制列入待确认项 |

---

### 缺失信息处理配置

| 规则 | 配置值 |
|------|--------|
| 缺失超过 50% 时的行为 | 输出高风险警告，不阻断工作流 |
| 低信心假设处理 | 强制列入待确认项 |
| 全部字段缺失时的行为 | 骨架模式继续 |
| 待确认项表达方式 | 以问题形式表达（"是否...？"） |

---

### 阶段 B 批次依赖配置

| 批次 | 依赖文档 | 输出文档 |
|------|---------|---------|
| 1 | spec.md | project-overview.md, deployment-guide.md |
| 2 | design.md | high-level-design.md, api-spec.md, database-design.md, logging-guide.md |
| 3 | requirements.md | functional-spec.md, user-manual.md |
| 4 | deployment-guide.md | configuration-guide.md, operations-runbook.md |
| 5 | operations-runbook.md | incident-response-runbook.md |
| 6 | spec.md | security-auth-guide.md, third-party-integration.md |
| 7 | requirements.md + tasks.md | acceptance-checklist.md, faq.md（可选）, index.md |

---

### 失败处理策略配置

| 失败类型 | 处理策略 |
|---------|---------|
| 阶段 A 关键失败（spec.md 无法生成） | 暂停，请求用户补充信息 |
| 阶段 A 非关键失败 | 降级处理，继续后续步骤 |
| 阶段 B 单文档生成失败 | 跳过，在最终报告中标注 |
| 模板加载失败 | 降级使用内置通用模板，记录警告 |
| 一致性检查发现不一致 | 标注不一致项，输出修正建议，不阻断工作流 |

---

## 按环境差异配置 [必填]

project-delivery-docs 作为本地 Skill，不涉及开发/测试/生产多环境。所有执行在当前工作目录下完成。

| 场景 | 说明 |
|------|------|
| 首次生成 | 输出到 `docs/delivery/`（默认），不存在则自动创建 |
| 增量更新 | 仅重生成受影响文档，`--merge-strategy` 控制策略 |
| 已有文档 | 默认 `ask` 策略，询问后处理 |

---

## 假设前提与待确认项 [必填]

| 假设/待确认 | 影响范围 | 影响说明 |
|------------|---------|---------|
| > 📌 **假设 [AS-003]** | 模板降级 | 降级策略假设内置通用模板可用 |
| > ⚠️ **待确认 [TBC-001]** | 输出格式 | 若增加 PDF 导出，需新增格式转换相关配置 |
| > ⚠️ **待确认 [TBC-003]** | 多语言 | 若支持英文输出，需新增语言配置参数 |

---

## 参考文档

> 本配置文档的部署环境信息来源于 [deployment-guide.md](deployment-guide.md) 安装部署手册。
> 安全相关配置详见 [security-auth-guide.md](security-auth-guide.md)。
> 日志相关配置详见 [logging-guide.md](logging-guide.md)。
