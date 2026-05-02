# project-delivery-docs（项目交付文档生成器） — 日志说明文档

**文档编号：** DOC-011
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 开发人员、维护者

> ⚠️ **重要说明：** project-delivery-docs 是一个 Claude Code Skill，没有传统的应用日志系统（如 SLF4J/Logback）。本文档描述的是项目的变更记录（Git 提交历史）、文档版本追踪和问题追踪机制。

---

## 变更日志规范 [必填]

### Git 提交消息格式

所有变更通过 Git 管理，提交消息遵循以下格式：

```
<type>: <简短描述>

类型（type）：
- feat: 新功能
- fix: 缺陷修复
- refactor: 代码重构
- docs: 文档更新
- test: 测试相关
- chore: 构建/工具相关
```

**示例：**

```
feat: add ProcureEase example files
feat: add SKILL.md core execution instructions
feat: add user-facing, operations and specialized templates
feat: 添加 9 个交付文档模板文件
```

### 版本号管理

| 版本 | 变更内容 | 日期 |
|------|---------|------|
| v1.0 | 初始版本，19 个模板 + 3 个检查清单 + 1 个验证脚本 + 完整 SKILL.md | 2026-05 |

版本号记录于 `SKILL.md` 的 metadata 中：`version: "1.0.0"`

---

## 文档版本追踪 [必填]

### 版本追踪字段

每份交付文档的头部包含以下版本元信息：

```markdown
**文档编号：** DOC-XXX
**版本：** v1.0
**创建日期：** YYYY-MM-DD
**最后更新：** YYYY-MM-DD
```

通过 Git blame 可追踪任何行的最后修改者和时间：

```bash
git blame docs/delivery/spec/spec.md
```

### 变更影响追踪

使用增量更新影响矩阵（定义于 `SKILL.md` §13）追踪信息变化对文档的影响：

| 变化类型 | 必须重生成 | 建议联动检查 |
|---------|-----------|-------------|
| API 信息变化 | api-spec, functional-spec | high-level-design, acceptance-checklist |
| 数据库结构变化 | database-design, api-spec | high-level-design, configuration-guide |
| 部署环境变化 | deployment-guide, configuration-guide | operations-runbook, incident-response-runbook |
| 安全认证变化 | security-auth-guide | api-spec, deployment-guide, configuration-guide |
| 第三方集成变化 | third-party-integration | deployment-guide, configuration-guide, incident-response-runbook |
| 功能需求变化 | requirements, functional-spec, tasks | user-manual, acceptance-checklist, api-spec |

---

## 重要事件记录 [必填]

### 项目关键事件

| 事件编号 | 事件描述 | 关联文档 | 记录方式 |
|---------|---------|---------|---------|
| EVT-001 | 模板文件新增/修改/删除 | `templates/*.md` | Git commit |
| EVT-002 | 检查清单更新 | `checklists/*.md` | Git commit |
| EVT-003 | SKILL.md 工作流规则变更 | `SKILL.md` | Git commit |
| EVT-004 | 交付文档包生成 | `docs/delivery/` | 文档版本元信息 + Git commit |
| EVT-005 | 一致性检查执行 | 检查报告 | 嵌入 index.md |

### 查看变更历史

```bash
# 查看所有提交
git log --oneline

# 查看特定文件的变更历史
git log --oneline -- SKILL.md

# 查看两次提交之间的差异
git diff <commit1>..<commit2> -- templates/
```

---

## 问题追踪 [必填]

### 文档问题记录

项目使用以下标注格式在文档中直接标注问题：

- `📌 假设 [AS-XXX]`：基于假设的内容
- `⚠️ 待确认 [TBC-XXX]`：需要确认的问题
- `[待补充]`：明确缺失的内容

### 一致性检查报告

一致性检查（B4 步骤）的输出嵌入 `index.md`，格式如下：

| 检查维度 | 通过项 | 警告项 | 失败项 |
|---------|--------|--------|--------|
| 术语一致性 | N | N | N |
| 接口一致性 | N | N | N |
| 数据库一致性 | N | N | N |
| 部署信息一致性 | N | N | N |

---

## 参考文档

> 变更记录来源于 Git 提交历史。
> 版本信息详见 [project-overview.md](project-overview.md) 项目核心信息。
> 故障排障详见 [incident-response-runbook.md](incident-response-runbook.md)。
