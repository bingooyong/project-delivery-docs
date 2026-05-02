# project-delivery-docs（项目交付文档生成器） — 概要设计文档

**文档编号：** DESIGN-DOC-003
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02

> 本文档基于 [spec.md](spec.md) 中的技术架构和功能范围章节展开，为后续交付文档生成提供基础输入。

---

## 系统架构概述 [必填]

> 描述系统的整体分层架构，说明各层的职责和交互关系。

### 架构风格

project-delivery-docs 采用 **文件驱动架构（File-Driven Architecture）**。整个 Skill 由一组 Markdown 文件组成，SKILL.md 作为核心编排引擎，templates/ 提供格式定义，checklists/ 提供检查规则，scripts/ 提供验证逻辑。与传统的 Web 应用不同，Skill 没有 API 服务、数据库或运行时进程——所有功能通过 Claude Code 平台的 AI Agent 在工作流中解析和执行这些文件来完成。

### 分层说明

| 层级 | 名称 | 职责 | 主要技术 |
|------|------|------|---------|
| L1 | 指令层（Instruction Layer） | SKILL.md — 工作流定义、规则判断、模板调用指令、失败处理策略 | Markdown + 结构化规则 |
| L2 | 格式层（Format Layer） | templates/ — 19 个 Markdown 模板，定义各文档的章节结构和占位符 | Markdown + `{{占位符}}` 格式 |
| L3 | 验证层（Validation Layer） | checklists/ + scripts/ — 一致性检查清单、验收清单、目录结构验证脚本 | Markdown checklist + Shell |
| L4 | 资产层（Asset Layer） | assets/ + examples/ — 通用术语表、示例输入/输出参考文件 | Markdown |

### 架构图

```mermaid
flowchart TD
    subgraph Instruction[指令层 L1]
        SKILL[SKILL.md<br/>工作流编排引擎]
    end

    subgraph Format[格式层 L2]
        TPL[templates/<br/>19 个模板文件]
    end

    subgraph Validation[验证层 L3]
        CHK[checklists/<br/>3 个检查清单]
        SCR[scripts/<br/>1 个验证脚本]
    end

    subgraph Asset[资产层 L4]
        GLOSS[assets/terminology-glossary.md<br/>通用术语表]
        EX[examples/<br/>示例参考文件]
    end

    subgraph Output[输出层]
        SPEC[spec/<br/>4 份规格文档]
        DELIVERY[14 份交付文档]
        INDEX[index.md]
    end

    SKILL -->|A1-A9 工作流| SPEC
    SKILL -->|B1-B6 工作流| DELIVERY
    SKILL -->|调用模板| TPL
    SKILL -->|B4 步骤| CHK
    SKILL -->|可选验证| SCR
    SKILL -->|B2 步骤| GLOSS
    SKILL -->|参考| EX
    SPEC -->|输入| DELIVERY
    DELIVERY -->|汇总| INDEX
```

> 📌 **假设 [AS-001]：** 假设 Skill 在 Claude Code 沙箱环境中运行，文件系统操作受工作目录限制。实际安全边界待 Claude Code 版本确认后更新。

---

## 主要模块划分 [必填]

> 描述系统的主要功能模块及其职责边界。

### 模块列表

| 模块编号 | 模块名称 | 模块描述 | 关联功能需求 | 核心文件 |
|---------|---------|---------|------------|---------|
| MOD-001 | 工作流编排模块（WorkflowOrchestrator） | SKILL.md 中定义的阶段 A 和阶段 B 执行逻辑，控制工作流步骤顺序和条件分支 | REQ-001 ~ REQ-024 | `SKILL.md` |
| MOD-002 | 模板管理模块（TemplateManager） | 19 个 Markdown 模板文件的维护和调用，模板降级处理 | REQ-021, REQ-022 | `templates/*.md` (19 文件) |
| MOD-003 | 检查与验证模块（CheckValidator） | 一致性检查清单、验收清单、交付完整性检查清单、目录结构验证脚本 | REQ-014 ~ REQ-018, REQ-025 ~ REQ-028 | `checklists/*.md` (3 文件), `scripts/validate-doc-structure.sh` |
| MOD-004 | 资产与参考模块（AssetReference） | 通用术语表维护、示例输入/输出参考文件 | REQ-011 | `assets/terminology-glossary.md`, `examples/*.md` |
| MOD-005 | 输出管理模块（OutputManager） | 规格文档和交付文档的生成、存储、目录结构管理 | REQ-006 ~ REQ-009, REQ-012, REQ-013 | `docs/delivery/` 整个目录树 |

### 模块依赖关系

```mermaid
flowchart LR
    MOD1[MOD-001: 工作流编排] --> MOD2[MOD-002: 模板管理]
    MOD1 --> MOD3[MOD-003: 检查与验证]
    MOD1 --> MOD4[MOD-004: 资产与参考]
    MOD1 --> MOD5[MOD-005: 输出管理]
    MOD5 --> MOD2
    MOD5 --> MOD3
```

### 模块详情

#### MOD-001：工作流编排模块（WorkflowOrchestrator）

- **职责：** 定义阶段 A（9 步）和阶段 B（6 步）的执行逻辑，控制模板调用时机、检查清单执行时机、失败处理行为。这是 Skill 的"大脑"。
- **核心实体：** 工作流步骤（A1-A9, B1-B6）、规则集（内容下沉原则、编号体系、标注格式、缺失信息处理优先级链）
- **依赖模块：** MOD-002（模板管理）、MOD-003（检查与验证）、MOD-004（资产与参考）
- **上游调用方：** Claude Code Skill 平台（用户触发 Skill 时调用）

#### MOD-002：模板管理模块（TemplateManager）

- **职责：** 维护 19 个 Markdown 模板文件，定义每份交付文档的标准章节结构、占位符和章节必要性标注。支持模板缺失时的降级处理。
- **核心实体：** 模板文件（`.md`）、占位符（`{{字段名}}`）、章节标注（`[必填]` / `[可选]`）
- **依赖模块：** 无
- **上游调用方：** MOD-001（工作流编排，在阶段 B 步骤 B3 调用）

#### MOD-003：检查与验证模块（CheckValidator）

- **职责：** 提供文档质量和一致性保障机制，含 3 个检查清单（一致性检查/验收清单/交付完整性检查）和 1 个 Shell 验证脚本。
- **核心实体：** 检查项（checkbox 格式）、检查报告（通过/警告/失败）、检查维度（术语/接口/数据库/部署）
- **依赖模块：** MOD-005（检查目标为已生成的输出文档）
- **上游调用方：** MOD-001（工作流编排，在阶段 B 步骤 B4 和 B6 调用）

#### MOD-004：资产与参考模块（AssetReference）

- **职责：** 维护通用技术术语表（中英文对照），提供示例输入/输出参考文件，帮助用户理解期望的输入格式和输出质量。
- **核心实体：** 术语条目（`中文名称（EnglishName）：定义`）、示例文件（`.md`）
- **依赖模块：** 无
- **上游调用方：** MOD-001（工作流编排，在阶段 B 步骤 B2 调用术语表）

#### MOD-005：输出管理模块（OutputManager）

- **职责：** 管理生成的规格文档和交付文档的目录结构、文件命名、交叉引用链接。确保输出符合文件格式规范（UTF-8、LF、kebab-case）。
- **核心实体：** 规格文档（4 份）、交付文档（15 份，含 index.md）、目录树（`docs/delivery/`）
- **依赖模块：** MOD-002（模板管理，获取文件格式）、MOD-003（检查与验证，作为检查目标）
- **上游调用方：** MOD-001（工作流编排）

---

## 核心接口列表 [必填]

> project-delivery-docs 是一个 Claude Code Skill，没有传统意义上的 REST API 或 gRPC 接口。其"接口"表现为 Skill 触发机制和内部模块间的交互协议。

| 接口编号 | 接口名称 | 所属模块 | 触发方式 | 说明 |
|---------|---------|---------|---------|------|
| API-SKILL-001 | Skill 触发接口 | MOD-001 | 用户消息匹配触发关键词 | 用户输入含"交付文档/文档包/验收文档"等关键词时自动触发 |
| API-TPL-001 | 模板加载接口 | MOD-002 | MOD-001 调用 | 按文件名加载 templates/ 目录下的模板文件 |
| API-CHK-001 | 一致性检查接口 | MOD-003 | MOD-001 调用（B4 步骤） | 加载 checklists/consistency-checklist.md 并逐项执行 |
| API-ASSET-001 | 术语表加载接口 | MOD-004 | MOD-001 调用（B2 步骤） | 加载 assets/terminology-glossary.md |
| API-OUT-001 | 文档写入接口 | MOD-005 | MOD-001 调用 | 生成并写入 `.md` 文件到 docs/delivery/ 目录 |

> ⚠️ **待确认 [TBC-004]：** 未来版本若增加与 Jira/Linear 等项目管理工具的集成，将在本表中补充外部 API 接口条目。

---

## 数据模型概要 [必填]

> project-delivery-docs 没有传统关系型数据库。其"数据"以 Markdown 文件形式存储。以下描述的是文件系统的逻辑实体模型。

### 核心实体列表

| 实体编号 | 实体名称（中文） | 实体名称（英文） | 所属模块 | 存储形式 |
|---------|---------------|----------------|---------|---------|
| ENT-001 | 模板文件 | Template | MOD-002 | `templates/*.md` |
| ENT-002 | 检查清单 | Checklist | MOD-003 | `checklists/*.md` |
| ENT-003 | 术语条目 | GlossaryEntry | MOD-004 | `assets/terminology-glossary.md` |
| ENT-004 | 规格文档 | SpecDocument | MOD-005 | `docs/delivery/spec/*.md` |
| ENT-005 | 交付文档 | DeliveryDocument | MOD-005 | `docs/delivery/*.md` |
| ENT-006 | 验证脚本 | ValidationScript | MOD-003 | `scripts/*.sh` |

### 实体关系

```mermaid
erDiagram
    WorkflowOrchestrator ||--o{ Template : "调用 19 个模板"
    WorkflowOrchestrator ||--o{ Checklist : "调用 3 个检查清单"
    WorkflowOrchestrator ||--o{ GlossaryEntry : "引用术语表"
    WorkflowOrchestrator ||--o{ SpecDocument : "生成 4 份规格文档"
    WorkflowOrchestrator ||--o{ DeliveryDocument : "生成 14 份交付文档"
    SpecDocument ||--o{ DeliveryDocument : "作为输入源"
    Checklist ||--o{ DeliveryDocument : "检查一致性"
    Template ||--o{ DeliveryDocument : "定义格式"
```

> 完整的文件目录结构参见 [index.md](../index.md) 文档结构速览章节。

### 关键字段说明

| 实体 | 字段名 | 类型 | 说明 |
|------|--------|------|------|
| Template | `file_path` | `string` | 模板文件的相对路径，如 `templates/spec-template.md` |
| Template | `placeholders` | `string[]` | 模板中的占位符列表，如 `["{{项目名称}}", "{{版本号}}"]` |
| Template | `required_sections` | `string[]` | 标注为 `[必填]` 的章节列表 |
| Checklist | `check_items` | `CheckItem[]` | 检查项列表，每项含描述、状态、维度 |
| DeliveryDocument | `doc_id` | `string` | 文档编号，如 `DOC-001` |
| DeliveryDocument | `status` | `enum` | 生成状态：`已生成` / `骨架模式` / `待补充` |
| DeliveryDocument | `target_reader` | `string[]` | 目标读者列表 |

---

## 集成点说明 [可选]

> 描述系统与外部系统或服务的集成方式。

| 集成编号 | 外部系统/服务 | 集成方式 | 数据流向 | 协议 | 用途 |
|---------|------------|---------|---------|------|------|
| INT-001 | Claude Code 平台 | Skill 挂载 | 入向（触发） | Skill API | Skill 注册、触发、运行 |
| INT-002 | Git 版本控制 | 本地文件系统 | 出向 | Git CLI | 模板和文档的版本管理 |

### 集成详情

#### INT-001：Claude Code 平台集成

- **触发条件：** 用户消息匹配 Skill 触发关键词（交付文档/文档包/验收文档等）
- **调用频率：** 按需触发
- **容错策略：** Skill 执行失败不阻断主会话
- **超时设置：** 无（同步执行）

#### INT-002：Git 版本控制集成

- **触发条件：** 用户手动执行 git commit
- **调用频率：** 按需
- **容错策略：** 无（本地操作）
- **超时设置：** 无

> 📌 **假设 [AS-004]：** 假设当前版本不包含外部 API 集成（如 Jira/Linear/Confluence）。这些集成在 v1.1+ 版本中评估。实际集成需求待项目确认后更新。

---

## 技术决策记录 [可选]

> 记录关键的技术选型决策及其原因。

| 决策编号 | 决策项 | 选择方案 | 备选方案 | 决策原因 |
|---------|--------|---------|---------|---------|
| TD-001 | 输出格式 | Markdown（`.md`） | PDF / DOCX / HTML | Markdown 通用、易版本控制、可被 Pandoc 等工具转换为其他格式 |
| TD-002 | 模板格式 | `{{占位符}}` 双花括号 | `<%变量%>` 或 `${变量}` | 简洁直观，不与其他 Markdown 语法冲突，与 Mustache/Handlebars 模板语法兼容 |
| TD-003 | 验证脚本语言 | Shell（Bash） | Python / Node.js | 零依赖，Claude Code 沙箱环境原生支持 |
| TD-004 | 文件命名规范 | kebab-case（全小写连字符） | snake_case / camelCase | 与 Markdown/Web URL 惯例一致，避免大小写敏感问题 |
| TD-005 | 编码与行尾 | UTF-8 + LF | UTF-8 + CRLF 或其他 | 跨平台兼容（Linux/macOS/Windows），Git 默认推荐 |
| TD-006 | 编号体系 | 前缀 + 3 位数字（如 REQ-001） | UUID / 自然数 | 人类可读、便于引用和讨论，前缀明确标识类型 |

---

## 参考文档

> 本文档的设计决策来源于 [spec.md](spec.md) 技术约束章节。
> 模板文件详见 `templates/` 目录下 19 份模板文件。
> 交付文档详见 [tasks.md](tasks.md)。
