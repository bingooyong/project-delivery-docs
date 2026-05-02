# project-delivery-docs（项目交付文档生成器） — 用户使用手册

**文档编号：** DOC-006
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 最终用户

> 本文档基于 [functional-spec.md](functional-spec.md) 的功能模块描述编写，使用操作导向的语言说明如何使用 project-delivery-docs Skill。

---

## 系统概述 [必填]

### 什么是 project-delivery-docs

project-delivery-docs 是一个 Claude Code Skill，用于自动生成软件项目的完整交付文档包。您只需要在 Claude Code 对话中提供项目的基本信息（项目名称、业务背景、功能模块、技术栈等），Skill 会自动执行两阶段工作流：阶段 A 将信息结构化为四层规格文档，阶段 B 基于规格层批量生成 14 份标准化交付文档。

最终输出为一个完整的 `docs/delivery/` 目录，包含项目概述、功能说明、接口文档、数据库设计、部署手册、运维手册、安全文档等，可直接作为项目验收交付物。

### 系统访问方式

| 项目 | 说明 |
|------|------|
| 使用方式 | 在 Claude Code 对话界面中输入触发语句 |
| 前置条件 | project-delivery-docs Skill 已安装到 `~/.claude/skills/` |
| 无需账号 | Skill 在本地运行，无需额外登录 |

### 系统角色说明

| 角色 | 主要职责 | 可使用功能 |
|------|---------|-----------|
| 项目文档使用者（DocConsumer） | 提供项目信息，触发 Skill 生成文档 | 阶段 A + 阶段 B 全部功能 |
| Skill 维护者（SkillMaintainer） | 维护模板、检查清单，扩展 Skill 功能 | 编辑 SKILL.md / 模板 / 检查清单 |

> 完整的角色权限说明详见 [security-auth-guide.md](security-auth-guide.md) 安全认证与权限文档。

---

## 项目文档使用者操作指南 [必填]

### 如何触发 Skill 生成文档

**方式一：完整触发语句（推荐）**

在 Claude Code 对话中发送以下格式的消息：

```
请使用 project-delivery-docs skill 帮我把以下项目信息生成完整的交付文档包：

项目名称：<您的项目名称>
业务背景：<项目背景描述>
目标用户：<用户角色列表>
核心功能模块：
- 模块一
- 模块二
- 模块三
技术栈：<语言、框架、数据库、部署方式>
安全要求：<认证方式、权限模型>
```

**方式二：关键词触发**

输入含以下关键词的消息即可触发：
- "交付文档"、"文档包"、"验收文档"、"项目文档"、"规格文档"

示例：
```
我的项目要做验收了，请生成所有交付文档
```

> 📌 **假设 [AS-002]：** 假设用户具备基础的项目描述能力，能够提供项目名称和至少 3 个功能模块。（信心等级：高）

### 如何提供项目信息

**最小必填：** 项目名称。仅有项目名称时，Skill 会以骨架模式生成文档，所有不确定的信息标注为 `[待补充]`。

**建议提供（可显著提升文档质量）：**

| 信息类别 | 示例 |
|---------|------|
| 业务背景与目标 | "某制造企业需要替换 Excel 采购流程..." |
| 目标用户角色 | "采购员、部门负责人、供应商、系统管理员" |
| 核心功能模块 | "采购申请与审批、供应商管理、采购订单管理" |
| 技术栈 | "Java 17 + Spring Boot 3.x + MySQL 8.0 + Vue 3" |
| 部署环境 | "Docker + 客户内网服务器" |
| API 端点列表 | "GET /api/v1/users, POST /api/v1/orders" |
| 安全要求 | "RBAC 权限控制 + JWT 认证 + 操作日志审计" |

### 如何查看生成的文档

Skill 执行完成后，文档输出到当前工作目录的 `docs/delivery/` 下：

```
docs/delivery/
├── index.md                    # 文档包索引 — 推荐首先阅读
├── spec/                       # 规格文档（阶段 A 输出）
│   ├── spec.md                 # 项目规格文档
│   ├── requirements.md         # 功能需求文档
│   ├── design.md               # 概要设计文档
│   └── tasks.md                # 交付任务文档
├── project-overview.md         # 项目概述
├── functional-spec.md          # 功能说明文档
├── high-level-design.md        # 概要设计文档
├── api-spec.md                 # API 接口文档
├── database-design.md          # 数据库设计文档
├── user-manual.md              # 用户使用手册
├── deployment-guide.md         # 安装部署手册
├── configuration-guide.md      # 配置说明文档
├── operations-runbook.md       # 运维手册
├── incident-response-runbook.md # 应急手册
├── logging-guide.md            # 日志说明文档
├── security-auth-guide.md      # 安全认证与权限文档
├── third-party-integration.md  # 第三方依赖与集成说明
├── acceptance-checklist.md     # 验收清单
└── faq.md                      # 常见问题（可选）
```

使用任意 Markdown 编辑器（VS Code、Typora、Obsidian 等）或文本编辑器打开阅读。

### 如何理解文档中的标注

| 标注格式 | 含义 | 操作建议 |
|---------|------|---------|
| `📌 假设 [AS-XXX]` | 基于推断的假设，未确认 | 逐项确认后更新或移除 |
| `⚠️ 待确认 [TBC-XXX]` | 需要确认的问题 | 以问题形式表达（"是否...？"），确认后更新 |
| `[待补充]` | 明确缺失的内容 | 补充实际信息后移除标注 |
| `[必填]` / `[可选]` | 章节必要性标注 | 必填章节必须填充或至少标注待确认 |

### 如何补充信息（增量更新）

如果初次生成时信息不完整，补充信息后 Skill 仅重新生成受影响文档：

1. 在对话中提供补充信息
2. Skill 根据影响矩阵判断需重生成的文档
3. 自动执行局部重生成，其他文档保持不变

示例：
```
API 信息更新了：新增了 POST /api/v1/orders/batch-create 接口
```

Skill 会仅重生成 `api-spec.md` 和 `functional-spec.md`。

### 如何使用可选参数

| 参数 | 效果 | 示例 |
|------|------|------|
| `--include-faq true` | 同时生成 FAQ 文档 | 在触发语句末尾添加 |
| `--docs <子集>` | 仅生成指定文档 | `--docs project-overview,api-spec` |
| `--merge-strategy overwrite` | 覆盖已存在的文档 | 默认是 ask（询问） |

---

## Skill 维护者操作指南 [必填]

### 如何新增模板

1. 在 `templates/` 目录创建新的 `.md` 模板文件
2. 使用 `{{占位符}}` 格式标记需填充字段
3. 章节标题使用 `[必填]` / `[可选]` 标注必要性
4. 在 `SKILL.md` §9 模板调用规则表中注册新模板
5. 更新 `checklists/delivery-completeness-checklist.md` 中的模板数量

### 如何修改工作流规则

1. 编辑 `SKILL.md` 中对应章节
2. 提交时使用 `feat:` 或 `fix:` 类型的 commit
3. 运行验证脚本确认模板完整：
   ```bash
   bash scripts/validate-doc-structure.sh
   ```

### 如何添加检查清单

1. 在 `checklists/` 目录创建新的检查清单文件
2. 使用 checkbox 格式 `- [ ] 检查项描述`
3. 在 `SKILL.md` §10 一致性检查规则中扩展检查维度
4. 更新 `checklists/delivery-completeness-checklist.md`

### 如何更新术语表

编辑 `assets/terminology-glossary.md`，遵循以下格式：

```
中文名称（EnglishName）：定义
```

新增术语放在对应分类下，保持格式一致。

---

## 常见问题 [可选]

### 触发与使用

**Q：Skill 没有触发怎么办？**

1. 检查 Skill 是否正确安装到 `~/.claude/skills/project-delivery-docs/`
2. 确认 `SKILL.md` 文件存在且格式正确
3. 尝试在消息中明确提及 `project-delivery-docs`
4. 检查消息是否包含触发关键词（交付文档/文档包/验收文档）

**Q：项目信息很少，能生成文档吗？**

可以。只要提供项目名称，Skill 会以骨架模式生成文档，缺失的信息标注为 `[待补充]` 或 `TBC-XXX`。后续补充信息后可增量更新。

**Q：生成的文档不准确怎么办？**

检查文档中标注为 `📌 假设 [AS-XXX]` 的内容，这些是基于推断生成的。提供更完整的项目信息后重新生成即可。

### 文档定制

**Q：可以只生成部分文档吗？**

可以。使用 `--docs` 参数指定需要生成的文档子集。例如：`--docs project-overview,api-spec,deployment-guide`

**Q：已有的文档会被覆盖吗？**

默认策略是 `ask`（询问），Skill 会在覆盖前征求确认。可以通过 `--merge-strategy merge` 使用差异合并策略，保留您手动编辑的章节。

---

## 假设前提与待确认项 [必填]

| 功能模块 | 依赖的假设/待确认 | 影响说明 |
|---------|-----------------|---------|
| 系统访问 | > 📌 **假设 [AS-001]** | 假设用户已安装 Claude Code 和本 Skill |
| 操作能力 | > 📌 **假设 [AS-002]** | 假设用户具备基础的 Markdown 阅读和编辑能力 |
| 格式输出 | > ⚠️ **待确认 [TBC-001]** | 若增加 PDF 导出，本手册需补充导出操作说明 |
| 工具集成 | > ⚠️ **待确认 [TBC-004]** | 若集成 Jira/Linear，本手册需补充集成操作说明 |

---

## 参考文档

> 本文档的操作指南来源于 [functional-spec.md](functional-spec.md) 功能模块描述。
> 系统功能详细定义详见 [spec/requirements.md](spec/requirements.md) 功能需求列表。
> 权限角色定义详见 [security-auth-guide.md](security-auth-guide.md) 安全认证与权限文档。
> 部署安装详见 [deployment-guide.md](deployment-guide.md) 安装部署手册。
> 更多常见问题详见 [faq.md](faq.md) FAQ。
