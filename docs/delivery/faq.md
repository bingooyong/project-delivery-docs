# project-delivery-docs（项目交付文档生成器） — 常见问题

**文档编号：** DOC-015
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 全体用户

> 本文档为项目交付文档生成器使用过程中的常见问题解答。

---

## 触发与安装

**Q：Skill 如何安装？**

将 Skill 目录复制到 `~/.claude/skills/project-delivery-docs/` 即可。详见 [deployment-guide.md](deployment-guide.md) 安装步骤章节。

**Q：为什么我的消息没有触发 Skill？**

确保消息中包含触发关键词之一：交付文档、文档包、验收文档、项目文档、规格文档。也可以明确提及 `project-delivery-docs`。

**Q：触发后 Skill 没有反应？**

检查 `~/.claude/skills/project-delivery-docs/SKILL.md` 是否存在且 YAML 头部格式正确。

---

## 文档生成

**Q：最少需要提供多少信息？**

最少仅需项目名称。Skill 会以骨架模式生成文档，缺失信息标注为 TBC-XXX。

**Q：生成的文档有占位符怎么办？**

含 `{{占位符}}` 的章节表示信息缺失。补充对应信息后重新触发生成，Skill 会增量更新受影响文档。

**Q：可以只生成部分文档吗？**

可以，使用 `--docs` 参数。例如 `--docs project-overview,api-spec,deployment-guide`。

**Q：文档已存在时会覆盖吗？**

默认策略是 `ask`（询问后决定）。可通过 `--merge-strategy overwrite` 或 `--merge-strategy merge` 调整。

**Q：为什么 api-spec.md 和 database-design.md 的内容与预期不同？**

project-delivery-docs 本身是一个 Claude Code Skill，没有传统 REST API 或数据库。这些文档描述的是 Skill 的内部接口和文件实体模型。对于有传统 API 和数据库的项目（如 Web 应用），这些文档会按标准格式生成。

---

## 文档质量

**Q：文档中的假设是什么意思？**

标注 `📌 假设 [AS-XXX]` 的内容是 Skill 基于行业通用做法或上下文推断生成的，未经过确认。建议逐项核实后更新或移除标注。

**Q：如何确认待确认项？**

标注 `⚠️ 待确认 [TBC-XXX]` 的问题需要以"是否...？"的形式回答。确认后补充信息即可触发增量更新。

**Q：一致性检查报告在哪里？**

嵌入在 `index.md` 中。也可以单独查看 `checklists/consistency-checklist.md`。

---

## 定制与扩展

**Q：如何新增一种文档类型？**

1. 在 `templates/` 目录创建模板文件
2. 在 `SKILL.md` §9 模板调用规则表中注册
3. 更新 `checklists/delivery-completeness-checklist.md`

**Q：如何修改文档的章节结构？**

编辑 `templates/` 目录下对应模板文件。注意保持占位符 `{{字段名}}` 格式和章节必要性标注 `[必填]` / `[可选]`。

**Q：支持自定义编号前缀吗？**

当前编号体系（REQ-/AS-/TBC-/TASK-/DOC-/API-/DB-）是固定的。如需修改，需要编辑 `SKILL.md` §编号体系和 `CLAUDE.md` 中的编号体系定义。

---

## 版本与维护

**Q：如何检查当前 Skill 版本？**

```bash
grep "version:" ~/.claude/skills/project-delivery-docs/SKILL.md
```

当前最新版本：v1.0.0

**Q：如何升级到新版本？**

详见 [deployment-guide.md](deployment-guide.md) 升级步骤章节。

**Q：生成的文档包如何备份？**

```bash
tar -czf delivery-docs-backup-$(date +%Y%m%d).tar.gz docs/delivery/
```

详见 [operations-runbook.md](operations-runbook.md) 备份与恢复章节。

---

## 参考文档

> 使用指南详见 [user-manual.md](user-manual.md) 用户使用手册。
> 安装详见 [deployment-guide.md](deployment-guide.md) 安装部署手册。
> 故障排查详见 [incident-response-runbook.md](incident-response-runbook.md) 应急手册。
