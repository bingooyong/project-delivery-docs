# project-delivery-docs（项目交付文档生成器） — 第三方依赖与集成说明

**文档编号：** DOC-013
**版本：** v1.0
**创建日期：** 2026-05-02
**最后更新：** 2026-05-02
**面向读者：** 开发人员

> ⚠️ **重要说明：** project-delivery-docs v1.0 是一个纯本地的 Claude Code Skill，没有第三方外部 API 集成。本文档描述其唯一的平台依赖——Claude Code 平台集成。

---

## 依赖列表 [必填]

### 依赖总览

| 依赖编号 | 名称 | 类别 | 用途 | 关键程度 | 集成方式 |
|---------|------|------|------|---------|---------|
| EXT-001 | Claude Code 平台 | 运行平台 | Skill 宿主环境，提供 AI Agent 执行能力 | **高** | Skill 挂载 |
| EXT-002 | Git | 版本控制 | 模板和文档版本管理 | **中** | CLI 命令 |
| EXT-003 | Shell（Bash） | 脚本运行 | 目录结构验证脚本 | **低** | CLI 执行 |

---

### EXT-001：Claude Code 平台

#### 基本信息

| 项目 | 说明 |
|------|------|
| 名称 | Claude Code |
| 提供方 | Anthropic |
| 用途 | Skill 宿主平台 — 加载 SKILL.md、提供 AI Agent 执行环境、处理文件读写 |
| 关键程度 | **高**（不可用则 Skill 无法运行） |
| 集成方式 | Skill 挂载于 `~/.claude/skills/` |
| 版本要求 | Claude Code v1.0+ |

#### 集成架构

```mermaid
sequenceDiagram
    participant User as 用户
    participant CC as Claude Code 平台
    participant Skill as project-delivery-docs Skill

    User->>CC: 发送含触发关键词的消息
    CC->>Skill: 加载 SKILL.md
    Skill->>CC: 执行阶段 A 工作流（A1-A9）
    Skill->>CC: 执行阶段 B 工作流（B1-B6）
    CC->>User: 显示工作流进度和结果
    Skill->>CC: 写入 .md 文件到 docs/delivery/
    CC->>User: 确认文件写入成功
```

#### 容错策略

| 故障场景 | 处理方式 |
|---------|---------|
| Claude Code 平台不可用 | Skill 无法运行，等待平台恢复 |
| Skill 加载失败 | 检查 SKILL.md 格式和 YAML 头部 |
| 文件写入权限不足 | 提示用户检查目录权限 |

---

### EXT-002：Git

#### 基本信息

| 项目 | 说明 |
|------|------|
| 名称 | Git |
| 用途 | 模板、检查清单和文档的版本管理 |
| 关键程度 | **中**（不可用不影响 Skill 核心功能） |
| 集成方式 | 本地 CLI 命令 |
| 版本要求 | Git 2.0+ |

---

### EXT-003：Shell（Bash）

#### 基本信息

| 项目 | 说明 |
|------|------|
| 名称 | Bash Shell |
| 用途 | 运行 `scripts/validate-doc-structure.sh` 验证脚本 |
| 关键程度 | **低**（不影响核心文档生成） |
| 集成方式 | CLI 执行 |
| 版本要求 | Bash 3.0+ |

---

## 容错与降级策略 [必填]

### 全局容错策略

| 策略 | 说明 | 适用场景 |
|------|------|---------|
| 文件缺失降级 | 模板文件缺失时使用 SKILL.md 内置通用模板 | 模板文件被误删 |
| 单步失败跳过 | 阶段 B 单文档生成失败时跳过，继续生成其余文档 | 个别模板损坏 |
| 骨架模式继续 | 即使 100% 信息缺失，仍生成文档骨架 | 用户仅提供项目名称 |

---

## 依赖健康监控 [可选]

| 依赖 | 检查方式 | 检查标准 |
|------|---------|---------|
| Claude Code 平台 | 对话中触发 Skill | Skill 正常加载并执行 |
| Git | `git --version` | 返回版本号 |
| Bash | `bash --version` | 返回版本号 |

---

## 无外部 API 集成说明

project-delivery-docs v1.0 **不包含**以下类型的集成：

- 项目管理工具（Jira / Linear）
- 文档发布平台（Confluence / Notion）
- 云存储服务（AWS S3 / Google Drive）
- 身份认证服务（OAuth / LDAP / SSO）
- 支付服务
- 消息通知服务（Slack / Email）
- 监控告警服务

> ⚠️ **待确认 [TBC-004]：** 未来版本（v1.1+）可能会增加与项目管理工具（Jira/Linear）的集成，用于自动填充需求文档。请评估该需求的优先级。

---

## 假设前提与待确认项 [必填]

| 假设/待确认 | 影响范围 | 影响说明 |
|------------|---------|---------|
| > 📌 **假设 [AS-001]** | Claude Code 平台 | 假设 Claude Code 平台正常运行且版本兼容 |
| > ⚠️ **待确认 [TBC-004]** | 工具集成 | 是否需要在 v1.1 增加 Jira/Linear 集成 |

---

## 参考文档

> 系统架构中的集成总览详见 [high-level-design.md](high-level-design.md) 集成架构章节。
> 部署安装详见 [deployment-guide.md](deployment-guide.md)。
> 安全相关详见 [security-auth-guide.md](security-auth-guide.md)。
