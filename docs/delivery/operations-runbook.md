# project-delivery-docs（项目交付文档生成器） — 运维手册

**文档编号：** DOC-009
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** Skill 维护者

> 本文档定义 project-delivery-docs Skill 的日常运维操作。作为 Claude Code Skill，运维操作主要集中在模板维护、文档质量保障和版本管理。

---

## 日常运维操作 [必填]

### 模板文件维护

**新增模板：**
```bash
# 1. 在 templates/ 目录创建新模板
touch templates/new-doc-template.md

# 2. 编辑模板内容（参考现有模板格式）
# 3. 在 SKILL.md §9 模板调用规则表中注册
# 4. 更新 checklists/delivery-completeness-checklist.md
```

**修改现有模板：**
```bash
# 1. 编辑模板文件
vim templates/spec-template.md

# 2. 验证占位符格式
grep -rn "{{.*}}" templates/

# 3. 提交变更
git add templates/spec-template.md
git commit -m "feat: update spec template structure"
```

**验证模板完整性：**
```bash
# 统计模板数量（预期 19）
ls templates/*.md | wc -l

# 验证每个模板都包含必要的占位符
for f in templates/*.md; do
  echo "$f: $(grep -c '{{' $f) placeholders"
done
```

### 检查清单维护

```bash
# 查看检查清单状态
ls -la checklists/

# 运行目录结构验证脚本
bash scripts/validate-doc-structure.sh
```

### SKILL.md 维护

```bash
# 版本号在文件头部的 metadata 中
grep "version:" SKILL.md

# 查看工作流规则变更历史
git log --oneline -- SKILL.md
```

---

## 健康检查 [必填]

### Skill 完整性检查

```bash
# 1. 检查核心文件存在
test -f SKILL.md && echo "✅ SKILL.md" || echo "❌ SKILL.md missing"
test -d templates/ && echo "✅ templates/" || echo "❌ templates/ missing"
test -d checklists/ && echo "✅ checklists/" || echo "❌ checklists/ missing"
test -d scripts/ && echo "✅ scripts/" || echo "❌ scripts/ missing"
test -d assets/ && echo "✅ assets/" || echo "❌ assets/ missing"
test -d examples/ && echo "✅ examples/" || echo "❌ examples/ missing"
```

### 模板数量检查

```bash
# 预期 19 个模板文件
TPL_COUNT=$(ls templates/*.md 2>/dev/null | wc -l)
if [ "$TPL_COUNT" -eq 19 ]; then
  echo "✅ 模板数量正常: $TPL_COUNT"
else
  echo "⚠️ 模板数量异常: $TPL_COUNT (预期 19)"
fi
```

### 检查清单数量检查

```bash
# 预期 3 个检查清单
CHK_COUNT=$(ls checklists/*.md 2>/dev/null | wc -l)
if [ "$CHK_COUNT" -eq 3 ]; then
  echo "✅ 检查清单数量正常: $CHK_COUNT"
else
  echo "⚠️ 检查清单数量异常: $CHK_COUNT (预期 3)"
fi
```

---

## 备份与恢复 [必填]

### 备份 Skill 文件

```bash
# 创建带时间戳的备份
BACKUP_DIR=~/.claude/skills/project-delivery-docs.bak.$(date +%Y%m%d_%H%M%S)
cp -r ~/.claude/skills/project-delivery-docs "$BACKUP_DIR"
echo "备份完成: $BACKUP_DIR"
```

### 备份已生成的文档包

```bash
# 备份 docs/delivery/ 目录
tar -czf delivery-docs-backup-$(date +%Y%m%d).tar.gz docs/delivery/
echo "文档包备份完成"
```

### 从备份恢复

```bash
# 恢复 Skill（指定备份目录）
rm -rf ~/.claude/skills/project-delivery-docs
cp -r <备份目录> ~/.claude/skills/project-delivery-docs

# 恢复文档包
tar -xzf delivery-docs-backup-20260502.tar.gz
```

---

## 性能监控 [可选]

project-delivery-docs 的性能主要体现在文档生成时间：

| 监控指标 | 目标值 | 当前状态 |
|---------|--------|---------|
| 单份文档生成时间 | ≤ 3 分钟 | 正常 |
| 全量文档包生成时间 | ≤ 30 分钟 | 正常 |
| 模板文件加载 | ≤ 1 秒 | 正常 |

### 耗时分析

```bash
# 使用 time 命令测量全流程耗时
time claude skill run project-delivery-docs --project-name "Test"
```

---

## 版本升级 [必填]

### 小版本升级（如 v1.0 → v1.1）

```bash
# 1. 备份当前版本
cp -r ~/.claude/skills/project-delivery-docs ~/.claude/skills/project-delivery-docs.bak

# 2. 拉取最新代码
cd /tmp/project-delivery-docs && git pull origin main

# 3. 更新 Skill 文件
cp -r SKILL.md templates/ checklists/ scripts/ assets/ examples/ ~/.claude/skills/project-delivery-docs/

# 4. 验证版本
grep "version:" ~/.claude/skills/project-delivery-docs/SKILL.md
```

### 升级后验证

- [ ] SKILL.md 版本号已更新
- [ ] 模板数量和检查清单数量正确
- [ ] 验证脚本运行正常
- [ ] Skill 触发正常
- [ ] 全量文档生成测试通过

---

## 假设前提与待确认项 [必填]

| 假设/待确认 | 影响说明 |
|------------|---------|
| > 📌 **假设 [AS-001]** | Skill 运维操作假设用户具备 Shell 命令行基础 |
| > 📌 **假设 [AS-002]** | 备份恢复流程假设 Skill 安装于默认路径 |
| > ⚠️ **待确认 [TBC-001]** | 若增加 PDF 导出，需增加 Pandoc 安装和配置相关的运维操作 |

---

## 参考文档

> 部署步骤详见 [deployment-guide.md](deployment-guide.md) 安装部署手册。
> 故障排查详见 [incident-response-runbook.md](incident-response-runbook.md) 应急手册。
> 配置参数详见 [configuration-guide.md](configuration-guide.md) 配置说明文档。
