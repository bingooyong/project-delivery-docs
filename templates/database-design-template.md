# {{项目名称}} — 数据库设计文档

**文档编号：** DOC-005
**版本：** {{版本号}}
**创建日期：** {{创建日期}}
**最后更新：** {{更新日期}}
**面向读者：** DBA、后端开发人员

> 本文档基于 [design-template.md](../design-template.md) 的数据模型概要章节展开，定义所有数据库表结构、字段说明、索引设计和约束。

---

## 数据库基本信息 [必填]

| 属性 | 内容 |
|------|------|
| 数据库类型 | {{数据库类型，如 MySQL 8.0 / PostgreSQL 15}} |
| 字符集 | UTF-8（`utf8mb4`） |
| 排序规则 | `utf8mb4_unicode_ci` |
| 引擎 | {{存储引擎，如 InnoDB}} |
| 命名规范 | 表名和字段名统一使用 snake_case |

---

## ER 图 [必填]

> 使用 Mermaid erDiagram 展示核心表之间的实体关系。

```mermaid
erDiagram
    {{table_name1}} ||--o{ {{table_name2}} : "{{关系描述}}"
    {{table_name1}} ||--o{ {{table_name3}} : "{{关系描述}}"
    {{table_name2}} ||--|{ {{table_name4}} : "{{关系描述}}"

    {{table_name1}} {
        bigint id PK "主键"
        varchar name "{{字段说明}}"
        varchar status "{{字段说明}}"
        datetime created_at "创建时间"
        datetime updated_at "更新时间"
    }

    {{table_name2}} {
        bigint id PK "主键"
        bigint table1_id FK "关联 {{table_name1}}"
        varchar title "{{字段说明}}"
        text content "{{字段说明}}"
        datetime created_at "创建时间"
        datetime updated_at "更新时间"
    }

    {{table_name3}} {
        bigint id PK "主键"
        bigint table1_id FK "关联 {{table_name1}}"
        varchar type "{{字段说明}}"
        int amount "{{字段说明}}"
        datetime created_at "创建时间"
    }

    {{table_name4}} {
        bigint id PK "主键"
        bigint table2_id FK "关联 {{table_name2}}"
        varchar description "{{字段说明}}"
        datetime created_at "创建时间"
    }
```

> 📌 **假设 [AS-001]：** 以上 ER 图展示的是基于当前信息推断的核心表关系。实际表结构和关系待数据库设计完成后更新。

---

## 表结构定义 [必填]

> 使用 DB-001 编号格式（3 位数字）对所有表进行编号。表结构定义是数据库设计的核心交付物。

### 表清单

| 表编号 | 表名 | 说明 | 所属模块 | 预估数据量级 |
|--------|------|------|---------|------------|
| DB-001 | `{{table_name1}}` | {{表说明}} | MOD-001 | {{数据量级}} |
| DB-002 | `{{table_name2}}` | {{表说明}} | MOD-001 | {{数据量级}} |
| DB-003 | `{{table_name3}}` | {{表说明}} | MOD-002 | {{数据量级}} |
| DB-004 | `{{table_name4}}` | {{表说明}} | MOD-003 | {{数据量级}} |

---

## 字段说明 [必填]

### DB-001：`{{table_name1}}`

**表说明：** {{表的用途和业务含义}}

| 字段名 | 类型 | 长度 | 可空 | 默认值 | 说明 | 备注 |
|--------|------|------|------|--------|------|------|
| `id` | `bigint` | - | 否 | 自增 | 主键 | PRIMARY KEY |
| `name` | `varchar` | 255 | 否 | - | {{字段说明}} | |
| `description` | `text` | - | 是 | NULL | {{字段说明}} | |
| `status` | `varchar` | 32 | 否 | `'active'` | {{字段说明}} | 枚举值见下方说明 |
| `sort_order` | `int` | - | 是 | 0 | 排序序号 | |
| `is_deleted` | `tinyint` | 1 | 否 | 0 | 逻辑删除标记 | 0-未删除，1-已删除 |
| `created_at` | `datetime` | - | 否 | CURRENT_TIMESTAMP | 创建时间 | |
| `updated_at` | `datetime` | - | 否 | CURRENT_TIMESTAMP | 更新时间 | ON UPDATE |
| `deleted_at` | `datetime` | - | 是 | NULL | 删除时间 | 软删除记录 |

**status 枚举值：**

| 值 | 说明 |
|---|------|
| `active` | 激活 |
| `inactive` | 停用 |
| `pending` | 待处理 |

**DDL 示例：**

```sql
CREATE TABLE `{{table_name1}}` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` VARCHAR(255) NOT NULL COMMENT '{{字段说明}}',
  `description` TEXT NULL COMMENT '{{字段说明}}',
  `status` VARCHAR(32) NOT NULL DEFAULT 'active' COMMENT '{{字段说明}}',
  `sort_order` INT NULL DEFAULT 0 COMMENT '排序序号',
  `is_deleted` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除标记',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted_at` DATETIME NULL COMMENT '删除时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='{{表说明}}';
```

### DB-002：`{{table_name2}}`

**表说明：** {{表的用途和业务含义}}

| 字段名 | 类型 | 长度 | 可空 | 默认值 | 说明 | 备注 |
|--------|------|------|------|--------|------|------|
| `id` | `bigint` | - | 否 | 自增 | 主键 | PRIMARY KEY |
| `table1_id` | `bigint` | - | 否 | - | 关联 {{table_name1}}.id | FOREIGN KEY |
| `title` | `varchar` | 500 | 否 | - | {{字段说明}} | |
| `content` | `text` | - | 是 | NULL | {{字段说明}} | |
| `created_by` | `bigint` | - | 否 | - | 创建人 ID | |
| `created_at` | `datetime` | - | 否 | CURRENT_TIMESTAMP | 创建时间 | |
| `updated_at` | `datetime` | - | 否 | CURRENT_TIMESTAMP | 更新时间 | ON UPDATE |

**DDL 示例：**

```sql
CREATE TABLE `{{table_name2}}` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
  `table1_id` BIGINT NOT NULL COMMENT '关联 {{table_name1}}.id',
  `title` VARCHAR(500) NOT NULL COMMENT '{{字段说明}}',
  `content` TEXT NULL COMMENT '{{字段说明}}',
  `created_by` BIGINT NOT NULL COMMENT '创建人 ID',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_{{table_name2}}_table1` FOREIGN KEY (`table1_id`) REFERENCES `{{table_name1}}` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='{{表说明}}';
```

---

## 索引设计 [必填]

> 索引设计应基于查询模式和性能需求。以下索引基于常规查询场景假设。

### DB-001：`{{table_name1}}`

| 索引名 | 字段 | 类型 | 说明 |
|--------|------|------|------|
| `PRIMARY` | `id` | PRIMARY KEY | 主键索引 |
| `idx_{{table_name1}}_status` | `status` | BTREE | 按状态查询 |
| `idx_{{table_name1}}_name` | `name` | BTREE | 按名称检索 |
| `idx_{{table_name1}}_created_at` | `created_at` | BTREE | 按创建时间排序 |
| `idx_{{table_name1}}_is_deleted` | `is_deleted` | BTREE | 逻辑删除过滤 |

**DDL 示例：**

```sql
CREATE INDEX `idx_{{table_name1}}_status` ON `{{table_name1}}` (`status`);
CREATE INDEX `idx_{{table_name1}}_name` ON `{{table_name1}}` (`name`);
```

### DB-002：`{{table_name2}}`

| 索引名 | 字段 | 类型 | 说明 |
|--------|------|------|------|
| `PRIMARY` | `id` | PRIMARY KEY | 主键索引 |
| `idx_{{table_name2}}_table1_id` | `table1_id` | BTREE | 按关联表查询 |
| `idx_{{table_name2}}_created_by` | `created_by` | BTREE | 按创建人查询 |
| `idx_{{table_name2}}_created_at` | `created_at` | BTREE | 按创建时间排序/分页 |

### 索引设计原则

- 所有主键使用自增 `bigint`，避免使用 UUID 作为主键
- 外键字段建立索引，保证关联查询性能
- 高频查询条件字段建立索引
- 避免建立过多索引，写密集表索引数量控制在 5 个以内
- 联合索引遵循最左前缀原则

---

## 约束定义 [可选]

> 定义表之间的约束关系和数据完整性规则。

### 外键约束

| 约束名 | 子表 | 子表字段 | 父表 | 父表字段 | 删除规则 | 更新规则 |
|--------|------|---------|------|---------|---------|---------|
| `fk_{{table_name2}}_table1` | `{{table_name2}}` | `table1_id` | `{{table_name1}}` | `id` | RESTRICT | CASCADE |
| `fk_{{table_name3}}_table1` | `{{table_name3}}` | `table1_id` | `{{table_name1}}` | `id` | RESTRICT | CASCADE |
| `fk_{{table_name4}}_table2` | `{{table_name4}}` | `table2_id` | `{{table_name2}}` | `id` | CASCADE | CASCADE |

### 唯一约束

| 约束名 | 表 | 字段 | 说明 |
|--------|------|------|------|
| `uk_{{表名}}_{{字段}}` | `{{table_name}}` | `{{字段名}}` | {{约束说明}} |

### 检查约束（CHECK）

| 约束名 | 表 | 表达式 | 说明 |
|--------|------|--------|------|
| `ck_{{表名}}_{{字段}}` | `{{table_name}}` | `{{表达式}}` | {{约束说明}} |

---

## 命名规范 [必填]

### 表名规范

| 规则 | 说明 | 示例 |
|------|------|------|
| 全小写 + snake_case | 使用下划线分隔单词 | `user_profile` |
| 复数形式 | 表名使用名词复数 | `users`, `orders` |
| 关联表命名 | 两个表名以下划线连接 | `user_role`, `order_item` |
| 前缀统一 | 同一模块表使用统一前缀 | `sys_user`, `sys_role` |

### 字段名规范

| 规则 | 说明 | 示例 |
|------|------|------|
| 全小写 + snake_case | 使用下划线分隔单词 | `user_name` |
| ID 字段 | 主键用 `id`，外键用 `{关联表}_id` | `id`, `user_id` |
| 布尔字段 | 使用 `is_` 或 `has_` 前缀 | `is_active`, `has_deleted` |
| 时间字段 | 使用 `_at` 后缀 | `created_at`, `updated_at` |
| 金额字段 | 使用 `_amount` 后缀，单位分为整数 | `total_amount` |
| 状态字段 | 使用 `status` 作为字段名 | `status` |

> 字段命名风格与 [api-spec-template.md](../api-spec-template.md) 中的请求/响应字段名保持一致（统一使用 snake_case）。

---

## 参考文档

> 本文档的数据模型来源于 [design-template.md](../design-template.md) 数据模型概要章节。
> 接口请求/响应字段与数据库字段的对照关系详见 [api-spec-template.md](../api-spec-template.md)。
> 数据库部署与备份策略详见 [operations-runbook.md](../operations-runbook.md) 运维手册。
