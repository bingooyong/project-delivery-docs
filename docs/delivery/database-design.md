# project-delivery-docs（项目交付文档生成器） — 数据库设计文档

**文档编号：** DOC-005
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 开发人员

> ⚠️ **重要说明：** project-delivery-docs 是一个 Claude Code Skill，没有传统关系型数据库。本文档描述的是 Skill 的"文件实体模型"——即以 Markdown 文件形式存储的逻辑数据结构。

---

## 存储基本信息 [必填]

| 属性 | 内容 |
|------|------|
| 存储类型 | 文件系统（Markdown 文件） |
| 编码 | UTF-8 |
| 行尾 | LF（Unix 风格） |
| 命名规范 | kebab-case（全小写连字符），如 `spec-template.md` |
| 版本控制 | Git（本地操作） |

---

## ER 图（文件实体关系） [必填]

```mermaid
erDiagram
    SKILL_md ||--o{ Template : "调用 19 个模板"
    SKILL_md ||--o{ Checklist : "调用 3 个检查清单"
    SKILL_md ||--o{ GlossaryEntry : "引用术语表"
    SKILL_md ||--o{ SpecDocument : "生成 4 份规格文档"
    SKILL_md ||--o{ DeliveryDocument : "生成 14 份交付文档"
    SpecDocument ||--o{ DeliveryDocument : "作为输入源"
    Checklist ||--o{ DeliveryDocument : "检查一致性"
    Template ||--o{ DeliveryDocument : "定义格式"

    Template {
        string file_path "模板文件路径"
        string[] placeholders "占位符列表"
        string[] required_sections "必填章节列表"
    }

    SpecDocument {
        string doc_id "文档编号 DOC-SPEC-0X"
        string version "版本号"
        string status "生成状态"
    }

    DeliveryDocument {
        string doc_id "文档编号 DOC-XXX"
        string version "版本号"
        string status "生成状态"
        string[] target_readers "目标读者列表"
    }

    Checklist {
        string file_path "检查清单路径"
        int check_count "检查项数量"
        string[] dimensions "检查维度"
    }
```

---

## 文件实体清单 [必填]

| 实体编号 | 实体名称 | 存储位置 | 数量 | 说明 |
|---------|---------|---------|------|------|
| ENT-001 | 模板文件 | `templates/` | 19 | Markdown 模板，含 `{{占位符}}` |
| ENT-002 | 检查清单 | `checklists/` | 3 | checkbox 格式的检查项列表 |
| ENT-003 | 验证脚本 | `scripts/` | 1 | Shell 脚本 |
| ENT-004 | 术语条目 | `assets/terminology-glossary.md` | 20 条 | 中英文对照术语定义 |
| ENT-005 | 示例文件 | `examples/` | 4 | 示例输入和输出参考 |
| ENT-006 | 规格文档 | `docs/delivery/spec/` | 4 | spec/requirements/design/tasks |
| ENT-007 | 交付文档 | `docs/delivery/` | 15 | 14 份交付文档 + index.md |
| ENT-008 | 工作流定义 | `SKILL.md` | 1 | 核心编排引擎 |

---

## 模板实体结构（ENT-001） [必填]

### 字段说明

| 字段名 | 类型 | 说明 |
|--------|------|------|
| `file_path` | `string` | 模板文件相对路径，如 `templates/spec-template.md` |
| `file_size` | `integer` | 文件大小（KB） |
| `placeholders` | `string[]` | 模板中的占位符列表，格式为 `{{字段名}}` |
| `required_sections` | `string[]` | 标注为 `[必填]` 的章节标题列表 |
| `optional_sections` | `string[]` | 标注为 `[可选]` 的章节标题列表 |
| `document_type` | `string` | 对应交付文档类型 |

### 文件清单

| 文件编号 | 文件名 | 对应交付文档 | 行数（估算） |
|---------|--------|------------|------------|
| TPL-01 | `spec-template.md` | spec.md | ~180 |
| TPL-02 | `requirements-template.md` | requirements.md | ~110 |
| TPL-03 | `design-template.md` | design.md | ~210 |
| TPL-04 | `tasks-template.md` | tasks.md | ~135 |
| TPL-05 | `project-overview-template.md` | project-overview.md | ~135 |
| TPL-06 | `functional-spec-template.md` | functional-spec.md | ~195 |
| TPL-07 | `high-level-design-template.md` | high-level-design.md | ~205 |
| TPL-08 | `api-spec-template.md` | api-spec.md | ~365 |
| TPL-09 | `database-design-template.md` | database-design.md | ~260 |
| TPL-10 | `user-manual-template.md` | user-manual.md | ~195 |
| TPL-11 | `deployment-guide-template.md` | deployment-guide.md | ~265 |
| TPL-12 | `configuration-guide-template.md` | configuration-guide.md | ~175 |
| TPL-13 | `operations-runbook-template.md` | operations-runbook.md | ~250 |
| TPL-14 | `incident-response-runbook-template.md` | incident-response-runbook.md | ~200 |
| TPL-15 | `logging-guide-template.md` | logging-guide.md | ~100 |
| TPL-16 | `security-auth-guide-template.md` | security-auth-guide.md | ~290 |
| TPL-17 | `third-party-integration-template.md` | third-party-integration.md | ~190 |
| TPL-18 | `acceptance-checklist-template.md` | acceptance-checklist.md | ~200 |
| TPL-19 | `faq-template.md` | faq.md | ~100 |

---

## 编号体系 [必填]

> 跨文档使用的统一编号前缀：

| 前缀 | 格式 | 示例 | 说明 |
|------|------|------|------|
| REQ- | REQ-001（3 位） | REQ-001 | 功能需求编号 |
| AS- | AS-001（3 位） | AS-001 | 假设前提编号 |
| TBC- | TBC-001（3 位） | TBC-001 | 待确认项编号 |
| TASK- | TASK-001（3 位） | TASK-001 | 交付任务编号 |
| DOC- | DOC-001（3 位） | DOC-001 | 文档编号 |
| API- | API-XXX-001 | API-SKILL-001 | 接口编号（无传统 API 时的替代） |
| DB- | DB-001（3 位） | DB-001 | 不使用（无数据库），由 ENT- 替代 |

---

## 命名规范 [必填]

### 文件命名规范

| 规则 | 说明 | 示例 |
|------|------|------|
| kebab-case | 全小写，单词以连字符分隔 | `spec-template.md`、`deployment-guide.md` |
| 禁止空格 | 使用连字符替代 | `user-manual.md` 而非 `user manual.md` |
| 禁止下划线 | 使用连字符替代 | `api-spec.md` 而非 `api_spec.md` |
| 禁止中文字符 | 文件名全部使用英文 | `faq.md` 而非 `常见问题.md` |
| 扩展名 | 统一 `.md` | 所有文件 |

### 目录结构规范

```
docs/delivery/
├── index.md
├── spec/
│   ├── spec.md
│   ├── requirements.md
│   ├── design.md
│   └── tasks.md
├── project-overview.md
├── functional-spec.md
├── high-level-design.md
├── api-spec.md
├── database-design.md
├── user-manual.md
├── deployment-guide.md
├── configuration-guide.md
├── operations-runbook.md
├── incident-response-runbook.md
├── logging-guide.md
├── security-auth-guide.md
├── third-party-integration.md
├── acceptance-checklist.md
└── faq.md
```

---

## 参考文档

> 本文档的数据模型来源于 [spec/design.md](spec/design.md) 数据模型概要章节。
> 目录结构详见 [project-overview.md](project-overview.md) 文档导航章节。
> 文件备份策略详见 [operations-runbook.md](operations-runbook.md) 备份章节。
