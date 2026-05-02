# project-delivery-docs

Claude Code Skill——以规格驱动（Spec-Driven）方式将项目信息结构化为 spec/requirements/design/tasks 四层规格，再批量生成覆盖完整交付周期的 14 类交付文档。

## 解决的问题

研发团队在项目交付阶段普遍面临：文档格式风格各异、遗漏关键文档（应急手册、安全说明等）、术语不统一、缺乏从需求到交付的追踪关系。本 Skill 将文档交付流程固化为可复用工作流。

## 安装

```bash
npx skills add bingooyong/project-delivery-docs
```

## 工作流

```
阶段 A（规格化）                      阶段 B（文档化）
用户输入 → 提炼 → 假设 → 待确认 →     规格层 → 统一术语 → 逐份生成 →
spec/requirements/design/tasks        14 类文档 → 一致性检查 → 验收清单
```

## 输出产物

4 份规格文档 + 14 份必选交付文档（含 index.md）+ 1 份可选 FAQ 文档。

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
└── faq.md（可选）
```

## 触发方式

在 Claude Code 中描述项目并请求生成交付文档：

```
帮我基于以下项目信息生成完整的项目交付文档包：[项目描述]
```

或直接引用 Skill：

```
使用 project-delivery-docs 生成交付文档
```

## 特性

- **规格驱动：** 先建立 spec/requirements/design/tasks 四层规格，再生成文档，保证追溯性
- **信息不足不中断：** 自动生成假设 + 标注信心等级 + 输出待确认项，骨架模式继续
- **一致性保障：** 统一术语表 + 单一事实来源 + 自动一致性检查
- **增量更新：** 补充信息后仅重生成受影响文档，不重做全部
- **skills.sh 兼容：** 可通过 `npx skills add` 安装

## 目录结构

```
.claude/skills/project-delivery-docs/
├── SKILL.md                 # 核心执行指令
├── templates/               # 19 个文档模板
├── examples/                # 4 个示例文件
├── checklists/              # 3 个检查清单
├── scripts/                 # 1 个验证脚本
└── assets/                  # 术语表
```

## 许可

MIT
