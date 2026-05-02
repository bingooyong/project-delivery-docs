# project-delivery-docs（项目交付文档生成器） — 安装部署手册

**文档编号：** DOC-007
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 运维工程师、开发者

> 本文档是部署信息的单一事实来源，定义 project-delivery-docs Skill 的完整安装和部署流程。project-delivery-docs 是一个 Claude Code Skill，安装方式与传统 Web 应用不同。

---

## 环境前提 [必填]

### 环境要求

| 环境 | 用途 | 要求 |
|------|------|------|
| Claude Code CLI | Skill 运行环境 | Claude Code v1.0+ 已安装 |
| Git | 版本控制 | Git 2.0+ |
| Shell | 验证脚本运行 | Bash（macOS/Linux 自带） |
| 操作系统 | 运行平台 | macOS / Linux（Claude Code 支持的平台） |

> 📌 **假设 [AS-001]：** 假设用户已安装 Claude Code CLI 并完成基本配置。Claude Code 安装方式详见其官方文档。（信心等级：高）

### 磁盘空间

| 项目 | 大小 |
|------|------|
| 模板文件（19 个） | ~200 KB |
| 检查清单（3 个） | ~10 KB |
| 脚本（1 个） | ~2 KB |
| 术语表 + 示例 | ~20 KB |
| SKILL.md | ~15 KB |
| 总计 | ~250 KB |

---

## 安装步骤 [必填]

### 步骤一：获取 Skill 代码

```bash
# 从 Git 仓库克隆
git clone <仓库地址> /tmp/project-delivery-docs
cd /tmp/project-delivery-docs
```

### 步骤二：安装 Skill 到 Claude Code

将 Skill 目录复制到 Claude Code 的 skills 目录：

```bash
# 创建目标目录
mkdir -p ~/.claude/skills/project-delivery-docs

# 复制 Skill 文件
cp -r SKILL.md templates/ checklists/ scripts/ assets/ examples/ ~/.claude/skills/project-delivery-docs/
```

或者使用 Skill 安装命令（如果 Claude Code 支持）：

```bash
# 通过 Skill 安装器安装
claude skills install project-delivery-docs
```

### 步骤三：验证安装

```bash
# 检查 SKILL.md 是否存在
ls -la ~/.claude/skills/project-delivery-docs/SKILL.md

# 检查模板文件数量
ls ~/.claude/skills/project-delivery-docs/templates/ | wc -l
# 预期输出: 19

# 运行结构验证脚本
bash ~/.claude/skills/project-delivery-docs/scripts/validate-doc-structure.sh
```

### 步骤四：测试 Skill 触发

在 Claude Code 对话中输入以下触发语句之一：

```
请使用 project-delivery-docs skill 帮我把以下项目信息生成完整的交付文档包
```

或

```
帮我基于以下项目信息生成完整的项目交付文档包：[粘贴项目描述]
```

如果 Claude Code 正确加载 Skill 并开始执行阶段 A 工作流，则安装成功。

---

## 配置说明 [必填]

### Skill 参数配置

project-delivery-docs Skill 支持以下可选参数：

| 参数名 | 默认值 | 说明 |
|--------|--------|------|
| `--docs` | 全部 14 类 | 指定生成的文档子集（如 `--docs project-overview,api-spec`） |
| `--output-dir` | `docs/delivery/` | 指定输出目录 |
| `--include-faq` | `false` | 是否生成 FAQ（设置为 `true` 启用） |
| `--merge-strategy` | `ask` | 文档已存在时的策略：`ask` / `overwrite` / `merge` |

> 配置项的完整列表详见 [configuration-guide.md](configuration-guide.md) 配置说明文档。

### 多环境说明

project-delivery-docs 作为本地 Skill 运行，不涉及传统意义上的开发/测试/生产多环境。每次执行在当前工作目录的 `docs/delivery/` 下生成输出。

---

## 部署验证 [必填]

### 验证清单

- [ ] `SKILL.md` 文件存在于 `~/.claude/skills/project-delivery-docs/`
- [ ] `templates/` 目录包含 19 个 `.md` 模板文件
- [ ] `checklists/` 目录包含 3 个 `.md` 检查清单
- [ ] `scripts/validate-doc-structure.sh` 存在且可执行
- [ ] `assets/terminology-glossary.md` 存在
- [ ] `examples/` 目录包含至少 1 个示例文件
- [ ] Skill 触发关键词正常响应（在对话中输入触发语句）
- [ ] 阶段 A 工作流正常执行（生成 4 份规格文档）
- [ ] 阶段 B 工作流正常执行（生成 14 份交付文档）

### 健康检查

```bash
# 验证 Skill 目录结构完整性
bash ~/.claude/skills/project-delivery-docs/scripts/validate-doc-structure.sh

# 检查模板文件内的占位符格式是否正确
grep -r "{{.*}}" ~/.claude/skills/project-delivery-docs/templates/ | wc -l
```

---

## 升级步骤 [必填]

### 从旧版本升级

```bash
# 1. 备份当前版本
cp -r ~/.claude/skills/project-delivery-docs ~/.claude/skills/project-delivery-docs.bak

# 2. 拉取最新代码
cd /tmp/project-delivery-docs
git pull origin main

# 3. 重新复制 Skill 文件
cp -r SKILL.md templates/ checklists/ scripts/ assets/ examples/ ~/.claude/skills/project-delivery-docs/

# 4. 验证升级后的版本
grep "版本：" ~/.claude/skills/project-delivery-docs/SKILL.md
```

### 回滚步骤

```bash
# 如果升级有问题，回滚到备份版本
rm -rf ~/.claude/skills/project-delivery-docs
mv ~/.claude/skills/project-delivery-docs.bak ~/.claude/skills/project-delivery-docs
```

### 升级验证

- [ ] `SKILL.md` 版本号已更新
- [ ] 新增模板文件已安装
- [ ] Skill 触发正常
- [ ] 工作流执行无异常

---

## 卸载步骤

```bash
# 删除 Skill 目录
rm -rf ~/.claude/skills/project-delivery-docs
```

卸载后，已生成的 `docs/delivery/` 目录和其中的文档不受影响，可正常阅读和编辑。

---

## 假设前提与待确认项 [必填]

> 以下部署流程基于当前信息生成，部分步骤依赖需确认的假设。

| 假设/待确认 | 影响章节 | 影响说明 |
|------------|---------|---------|
| > 📌 **假设 [AS-001]** | 环境前提 | 假设用户已安装 Claude Code CLI |
| > 📌 **假设 [AS-002]** | 安装步骤 | 假设用户具备基础的 Shell 命令行操作能力 |
| > ⚠️ **待确认 [TBC-001]** | 配置说明 | 未来版本若增加 PDF 导出功能，需要配置 Pandoc 依赖 |

---

## 参考文档

> 本文档是部署信息的单一事实来源。
> 配置参数定义详见 [configuration-guide.md](configuration-guide.md) 配置说明文档。
> 日常维护操作详见 [operations-runbook.md](operations-runbook.md) 运维手册。
> 安装故障排查详见 [incident-response-runbook.md](incident-response-runbook.md) 应急手册。
