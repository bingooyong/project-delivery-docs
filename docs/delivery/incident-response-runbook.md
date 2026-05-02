# project-delivery-docs（项目交付文档生成器） — 应急手册

**文档编号：** DOC-010
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** Skill 维护者

> 本文档定义 project-delivery-docs Skill 使用过程中的常见故障场景及处理步骤。

---

## 故障级别定义 [必填]

| 级别 | 名称 | 定义 | 影响范围 | 响应时间 |
|------|------|------|---------|---------|
| P1 | 严重 | Skill 完全无法触发或工作流全部中断 | 无法生成任何文档 | 立即处理 |
| P2 | 重要 | 部分文档生成失败或模板缺失 | 无法生成部分文档 | 1 小时内 |
| P3 | 一般 | 文档质量警告或格式偏差 | 文档仍可用但需修正 | 下一个工作日 |

---

## 常见故障处理 [必填]

### 故障 1：Skill 不触发

**级别：** P1

**症状：** 用户发送含触发关键词的消息后，Skill 未加载。

**排查步骤：**
1. 检查 Skill 文件是否存在：
   ```bash
   ls -la ~/.claude/skills/project-delivery-docs/SKILL.md
   ```
2. 检查 SKILL.md 的 YAML 头部格式是否正确：
   ```bash
   head -10 ~/.claude/skills/project-delivery-docs/SKILL.md
   ```
   应包含 `name: project-delivery-docs` 和 `compatibility: claude-code`
3. 确认消息包含触发关键词（"交付文档"、"文档包"、"验收文档"）

**解决方案：**
- 若文件不存在 → 重新安装 Skill
- 若 YAML 头部损坏 → 从 Git 仓库恢复原始 SKILL.md
- 若关键词问题 → 在消息中明确提及 `project-delivery-docs`

---

### 故障 2：模板文件缺失

**级别：** P2

**症状：** 生成报告显示某个模板加载失败，使用降级模式生成。

**排查步骤：**
1. 统计模板数量：
   ```bash
   ls ~/.claude/skills/project-delivery-docs/templates/*.md | wc -l
   ```
   预期输出：19
2. 检查缺失的具体文件：
   ```bash
   diff <(ls templates/*.md | xargs -n1 basename | sort) <(cat <<EOF | sort
   acceptance-checklist-template.md
   api-spec-template.md
   configuration-guide-template.md
   database-design-template.md
   deployment-guide-template.md
   design-template.md
   faq-template.md
   functional-spec-template.md
   high-level-design-template.md
   incident-response-runbook-template.md
   logging-guide-template.md
   operations-runbook-template.md
   project-overview-template.md
   requirements-template.md
   security-auth-guide-template.md
   spec-template.md
   tasks-template.md
   third-party-integration-template.md
   user-manual-template.md
   EOF
   )
   ```

**解决方案：**
- 从 Git 仓库恢复缺失的模板文件
- 降级模式生成的文档标注为"降级模式"，确认后决定是否重新生成

---

### 故障 3：文档生成结果为空或内容错误

**级别：** P2

**症状：** 生成的 `.md` 文件为空或内容明显错误。

**排查步骤：**
1. 检查生成的文件大小：
   ```bash
   find docs/delivery/ -name "*.md" -size 0
   ```
2. 查看错误报告（嵌入在 index.md 中）
3. 检查项目输入是否完整

**解决方案：**
- 补充项目信息后重新触发生成
- 使用 `--merge-strategy overwrite` 覆盖错误文档

---

### 故障 4：一致性检查发现大量不一致

**级别：** P3

**症状：** 一致性检查报告中有多个警告项或失败项。

**排查步骤：**
1. 在 `index.md` 中查看一致性检查报告
2. 逐项查看不一致的具体文件、章节和建议
3. 判断哪些是需要修复的真实问题，哪些是由于项目特殊性导致的假警告

**解决方案：**
- 核心概念名称不一致 → 统一后重新生成受影响文档
- 格式差异（如空格、标点）→ 低优先级，可手动修正或忽略
- 因项目类型（如 Skill 无传统 API/数据库）导致的假警告 → 标记为"不适用"

---

### 故障 5：验证脚本执行失败

**级别：** P3

**症状：** `bash scripts/validate-doc-structure.sh` 执行报错。

**排查步骤：**
1. 检查脚本可执行权限：
   ```bash
   ls -la scripts/validate-doc-structure.sh
   ```
2. 检查 Bash 是否可用：
   ```bash
   which bash
   ```
3. 手动查看脚本内容是否有语法错误。

**解决方案：**
```bash
# 添加执行权限
chmod +x scripts/validate-doc-structure.sh

# 重新执行
bash scripts/validate-doc-structure.sh
```

---

## 升级路径 [必填]

| 故障级别 | 第一响应人 | 升级条件 | 升级至 |
|---------|-----------|---------|--------|
| P1 | Skill 维护者 | 30 分钟内未解决 | 提交 Git Issue |
| P2 | Skill 维护者 | 4 小时内未解决 | 回滚到上一个版本 |
| P3 | Skill 维护者 | 无需升级 | 记录到待修复列表 |

---

## 回滚操作 [必填]

### 回滚到上一个版本

```bash
# 1. 确认备份存在
ls -d ~/.claude/skills/project-delivery-docs.bak*

# 2. 移除当前版本
rm -rf ~/.claude/skills/project-delivery-docs

# 3. 恢复备份
cp -r <最新备份目录> ~/.claude/skills/project-delivery-docs

# 4. 验证
bash ~/.claude/skills/project-delivery-docs/scripts/validate-doc-structure.sh
```

### Git 回滚

```bash
cd /tmp/project-delivery-docs
git log --oneline -5
git revert <有问题的commit>
# 重新安装 Skill
```

---

## 假设前提与待确认项 [必填]

| 假设/待确认 | 影响说明 |
|------------|---------|
| > 📌 **假设 [AS-001]** | 排查步骤假设用户具备 Shell 命令行基础 |
| > 📌 **假设 [AS-003]** | 降级处理假设内置通用模板可用 |

---

## 参考文档

> 日常运维操作详见 [operations-runbook.md](operations-runbook.md) 运维手册。
> 部署安装详见 [deployment-guide.md](deployment-guide.md) 安装部署手册。
> 日志追踪详见 [logging-guide.md](logging-guide.md) 日志说明文档。
