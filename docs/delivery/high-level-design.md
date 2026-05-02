# project-delivery-docs（项目交付文档生成器） — 概要设计文档（High-Level Design）

**文档编号：** DOC-003
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 架构师、开发人员

> 本文档基于 [spec/design.md](spec/design.md) 的技术架构章节展开，提供系统级的设计视图。project-delivery-docs 采用文件驱动架构，无传统后端服务、数据库或 API 网关。

---

## 系统架构图 [必填]

### 系统上下文图

```mermaid
C4Context
    title 系统上下文图 — project-delivery-docs

    Person(user, "项目文档使用者", "提供项目信息，触发 Skill 生成文档")
    System(skill, "project-delivery-docs", "Claude Code Skill — 规格驱动交付文档生成器")
    System_Ext(claude, "Claude Code 平台", "Skill 宿主环境，提供 AI Agent 执行能力")
    System_Ext(git, "Git 版本控制", "模板和文档版本管理")

    Rel(user, claude, "输入项目信息，触发 Skill")
    Rel(claude, skill, "加载 SKILL.md，执行工作流")
    Rel(skill, git, "提交变更")
```

### 容器图

```mermaid
flowchart TD
    subgraph UserSpace[用户空间]
        Input[项目信息输入]
        Output[交付文档输出]
    end

    subgraph SkillSpace[Skill 目录 — .claude/skills/project-delivery-docs]
        SKILL[SKILL.md<br/>工作流编排引擎]
        TPL[templates/<br/>19 个模板文件]
        CHK[checklists/<br/>3 个检查清单]
        SCR[scripts/<br/>1 个验证脚本]
        AST[assets/<br/>术语表]
        EX[examples/<br/>示例文件]
    end

    subgraph OutputSpace[输出目录 — docs/delivery/]
        SPEC[spec/<br/>4 份规格文档]
        DELIVERY[14 份交付文档]
        INDEX[index.md]
    end

    SKILL -->|A1-A9| SPEC
    SKILL -->|B1-B6| DELIVERY
    SKILL -->|调用| TPL
    SKILL -->|B4 步骤| CHK
    SKILL -->|B2 步骤| AST
    SKILL -->|可选验证| SCR
    SKILL -->|参考| EX
    SPEC -->|输入| DELIVERY
    DELIVERY -->|汇总| INDEX
```

> 📌 **假设 [AS-001]：** 假设 Skill 在 Claude Code 沙箱环境中运行，文件系统操作受工作目录限制。（信心等级：高）

---

## 模块设计 [必填]

### 模块总览

| 模块编号 | 模块名称（中文） | 模块名称（英文） | 职责 | 依赖模块 |
|---------|---------------|----------------|------|---------|
| MOD-001 | 工作流编排模块 | WorkflowOrchestrator | 定义阶段 A（9 步）和阶段 B（6 步）执行逻辑，控制模板调用时机和失败处理 | MOD-002, MOD-003, MOD-004 |
| MOD-002 | 模板管理模块 | TemplateManager | 19 个模板文件的维护、调用和降级处理 | 无 |
| MOD-003 | 检查与验证模块 | CheckValidator | 3 个检查清单 + 1 个 Shell 验证脚本 | MOD-005 |
| MOD-004 | 资产与参考模块 | AssetReference | 术语表维护 + 示例文件管理 | 无 |
| MOD-005 | 输出管理模块 | OutputManager | 规格文档和交付文档的生成与目录结构管理 | MOD-002 |

### MOD-001：工作流编排模块（WorkflowOrchestrator）

**模块职责：**

- 阶段 A 九步工作流：从项目输入接收到生成 tasks.md
- 阶段 B 六步工作流：从文档目录规划到验收清单输出
- 缺失信息处理优先级链：提炼已知 → 自动假设 → 生成 TBC → 骨架模式继续
- 失败处理：阶段 A 关键失败暂停、非关键失败降级、阶段 B 单文档失败跳过
- 增量更新：基于影响矩阵判断需重生成的文档

**内部组件（逻辑分层）：**

```mermaid
flowchart LR
    Trigger[触发层 — 关键词匹配] --> PhaseA[阶段A — 规格化 9 步]
    PhaseA --> PhaseB[阶段B — 文档化 6 步]
    PhaseB --> Consistency[一致性检查 B4]
    Consistency --> Report[报告输出 B5/B6]
```

**关键设计决策：**

- 两阶段串行执行，阶段 B 依赖阶段 A 输出
- 阶段 B 内部 7 批次顺序生成，批次间有依赖关系
- 任何步骤失败不终止整个工作流（骨架模式继续）

> 📌 **假设 [AS-003]：** 假设 SKILL.md 中的内置通用模板足以作为降级后备。（信心等级：中）

### MOD-002：模板管理模块（TemplateManager）

**模块职责：**

- 19 个 Markdown 模板文件的维护
- 模板调用：按文档类型加载对应模板
- 模板降级：文件缺失时使用 SKILL.md 内置通用模板
- 模板格式验证：检查占位符格式 `{{字段名}}` 和章节标注 `[必填]` / `[可选]`

**模板分类：**

| 类别 | 数量 | 包括 |
|------|------|------|
| 规格层模板 | 4 | spec, requirements, design, tasks |
| 规格与概述类交付模板 | 3 | project-overview, functional-spec, high-level-design |
| 接口与数据类交付模板 | 2 | api-spec, database-design |
| 用户与运维类交付模板 | 5 | user-manual, deployment-guide, configuration-guide, operations-runbook, incident-response-runbook |
| 专项与汇总类模板 | 5 | logging-guide, security-auth-guide, third-party-integration, acceptance-checklist, faq |

### MOD-003：检查与验证模块（CheckValidator）

**模块职责：**

- 一致性检查：术语/接口/数据库/部署 4 维度，≥ 50 项检查
- 验收清单：文档完整性 + 功能验收项
- 交付完整性检查：验证所有必需文件存在
- Shell 脚本验证：`validate-doc-structure.sh`

**检查清单文件：**

| 文件名 | 用途 |
|--------|------|
| `checklists/consistency-checklist.md` | 4 维度一致性检查 |
| `checklists/acceptance-checklist.md` | 项目级验收清单 |
| `checklists/delivery-completeness-checklist.md` | 模板和输出完整性检查 |

---

## 技术选型说明 [必填]

### 技术栈明细

| 类别 | 技术名称 | 版本 | 选型原因 |
|------|---------|------|---------|
| 运行平台 | Claude Code Skill | v1.0+ | Skill 宿主平台，唯一支持的运行环境 |
| 指令格式 | Markdown | - | 通用、易版本控制、AI Agent 可解析 |
| 模板格式 | Markdown + `{{占位符}}` | - | 简洁直观，兼容 Mustache 风格 |
| 编码 | UTF-8 + LF | - | 跨平台兼容 |
| 验证脚本语言 | Shell（Bash） | - | 零依赖，沙箱环境原生支持 |
| 版本控制 | Git | 2.0+ | 业界标准，本地操作即可 |
| 文件命名 | kebab-case | - | URL 友好，避免大小写问题 |
| 编号体系 | 前缀+3位数字 | - | 人类可读，便于引用 |

### 技术决策记录

| 决策编号 | 决策项 | 选择方案 | 备选方案 | 关键考量 |
|---------|--------|---------|---------|---------|
| TD-001 | 输出格式 | Markdown | PDF / DOCX | 通用、易版本控制、可后续转换 |
| TD-002 | 模板格式 | `{{占位符}}` | `<%变量%>` / `${变量}` | 不与其他 Markdown 语法冲突 |
| TD-003 | 验证脚本语言 | Shell | Python / Node.js | 零依赖，原生支持 |
| TD-004 | 文件命名 | kebab-case | snake_case / camelCase | URL 友好，避免大小写敏感 |
| TD-005 | 编号体系 | 前缀+3位数字 | UUID | 人类可读，前缀明确类型 |
| TD-006 | 架构风格 | 文件驱动 | 微服务 / 分层 | 无运行时服务，适合 Skill 特性 |

> ⚠️ **待确认 [TBC-001]：** 部分技术选型基于 Skill 平台特性。若未来平台变化，可能需要调整。

---

## 集成架构 [可选]

> project-delivery-docs 的集成点极少，无传统意义上的外部 API 集成。

### 集成总览

```mermaid
flowchart LR
    Skill[project-delivery-docs Skill] -->|挂载于| Claude[Claude Code 平台]
    Claude -->|提供给| User[用户]
    Skill -->|版本管理| Git[Git 本地仓库]
    User -->|输入项目信息| Claude
    Claude -->|输出文档| Output[docs/delivery/]
```

### 集成详情

| 集成编号 | 外部系统 | 集成方式 | 说明 |
|---------|---------|---------|------|
| INT-001 | Claude Code 平台 | Skill 挂载 | Skill 注册于 `.claude/skills/`，由平台触发执行 |
| INT-002 | Git 版本控制 | 本地 CLI | 模板和文档的版本管理 |

---

## 参考文档

> 本文档的技术架构来源于 [spec/design.md](spec/design.md) 系统架构概述章节。
> 接口交互详见 [api-spec.md](api-spec.md)。
> 文件实体模型详见 [database-design.md](database-design.md)。
> 部署方案详见 [deployment-guide.md](deployment-guide.md) 安装部署手册。
