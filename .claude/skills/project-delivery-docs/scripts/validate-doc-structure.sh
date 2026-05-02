#!/usr/bin/env bash
#
# validate-doc-structure.sh
# 文档结构验证脚本
#
# 用法：
#   ./validate-doc-structure.sh [目录路径]
#
# 参数：
#   目录路径    可选，要检查的文档目录路径。默认：docs/delivery/
#
# 依赖（仅标准 Unix 工具）：
#   find, grep, wc, echo, exit
#
# 检查项：
#   1. 必选文档文件存在性检查（14 类交付文档 + 4 份规格文档）
#   2. 章节标题数量检查（每个文件至少 3 个二级标题 `## `）
#   3. 文件命名规范检查（kebab-case：^[a-z0-9]+(-[a-z0-9]+)*\.md$）
#
# 退出码：
#   0 — 全部通过（FAIL_COUNT=0 且 WARN_COUNT=0）
#   1 — 有警告但无失败（WARN_COUNT > 0 且 FAIL_COUNT=0）
#   2 — 有失败（FAIL_COUNT > 0）

set -o pipefail

# ============================================================
# 初始化计数器
# ============================================================
PASS_COUNT=0
FAIL_COUNT=0
WARN_COUNT=0

# ============================================================
# 确定检查目录
# ============================================================
if [ -n "$1" ]; then
    TARGET_DIR="$1"
else
    TARGET_DIR="docs/delivery"
fi

if [ ! -d "$TARGET_DIR" ]; then
    echo "[FAIL] 目录不存在：$TARGET_DIR"
    exit 2
fi

echo "========================================"
echo "  文档结构验证"
echo "  检查目录：$TARGET_DIR"
echo "========================================"
echo ""

# ============================================================
# 定义必选文件列表
# ============================================================

# 14 类必选交付文档（位于 TARGET_DIR 根目录下）
DELIVERY_FILES=(
    "project-overview.md"
    "functional-spec.md"
    "high-level-design.md"
    "api-spec.md"
    "database-design.md"
    "user-manual.md"
    "deployment-guide.md"
    "configuration-guide.md"
    "operations-runbook.md"
    "incident-response-runbook.md"
    "logging-guide.md"
    "security-auth-guide.md"
    "third-party-integration.md"
    "acceptance-checklist.md"
)

# 4 份规格文档（位于 TARGET_DIR/spec/ 目录下）
SPEC_FILES=(
    "spec/spec.md"
    "spec/requirements.md"
    "spec/design.md"
    "spec/tasks.md"
)

# ============================================================
# 辅助函数
# ============================================================

# 检查文件是否存在
# 参数：$1 — 文件名（相对于 TARGET_DIR 的路径）
# 返回：0 存在，1 不存在
check_file_exists() {
    local file="$1"
    local full_path="${TARGET_DIR}/${file}"
    if [ -f "$full_path" ]; then
        return 0
    else
        return 1
    fi
}

# 获取文件的二级标题数量
# 参数：$1 — 文件名（相对于 TARGET_DIR 的路径）
# 输出：标题数量
get_h2_count() {
    local file="$1"
    local full_path="${TARGET_DIR}/${file}"
    if [ -f "$full_path" ]; then
        grep -c '^## ' "$full_path" 2>/dev/null || echo "0"
    else
        echo "0"
    fi
}

# 验证 kebab-case 文件名
# 参数：$1 — 文件名（不含路径）
# 返回：0 符合规范，1 不符合
is_kebab_case() {
    local fname="$1"
    # kebab-case：全小写，字母数字开头，字母数字和连字符组成，以 .md 结尾
    if echo "$fname" | grep -qE '^[a-z0-9]+(-[a-z0-9]+)*\.md$'; then
        return 0
    else
        return 1
    fi
}

# ============================================================
# 检查 1：必选文档文件存在性检查
# ============================================================
echo "--- 检查 1：必选文档文件存在性 ---"
echo ""

# 14 类必选交付文档
echo "  14 类必选交付文档："
for file in "${DELIVERY_FILES[@]}"; do
    if check_file_exists "$file"; then
        echo "    [PASS] $file"
        ((PASS_COUNT++))
    else
        echo "    [FAIL] $file — 文件缺失"
        ((FAIL_COUNT++))
    fi
done
echo ""

# 4 份规格文档
echo "  4 份规格文档："
for file in "${SPEC_FILES[@]}"; do
    if check_file_exists "$file"; then
        echo "    [PASS] $file"
        ((PASS_COUNT++))
    else
        echo "    [FAIL] $file — 文件缺失"
        ((FAIL_COUNT++))
    fi
done
echo ""

# ============================================================
# 检查 2：章节标题数量检查
# ============================================================
echo "--- 检查 2：章节标题数量检查（每个文件需要至少 3 个二级标题 `## `）---"
echo ""

# 合并所有必选文件列表用于章节检查
ALL_REQUIRED_FILES=("${DELIVERY_FILES[@]}" "${SPEC_FILES[@]}")

for file in "${ALL_REQUIRED_FILES[@]}"; do
    if check_file_exists "$file"; then
        h2_count=$(get_h2_count "$file")
        # 确保 h2_count 是数字
        if ! [[ "$h2_count" =~ ^[0-9]+$ ]]; then
            h2_count=0
        fi
        if [ "$h2_count" -ge 3 ]; then
            echo "  [PASS] $file — $h2_count 个二级标题"
            ((PASS_COUNT++))
        else
            echo "  [WARN] $file — 仅 $h2_count 个二级标题（需要至少 3 个）"
            ((WARN_COUNT++))
        fi
    else
        echo "  [WARN] $file — 文件不存在，跳过章节检查"
        ((WARN_COUNT++))
    fi
done
echo ""

# ============================================================
# 检查 3：文件命名规范检查
# ============================================================
echo "--- 检查 3：文件命名规范检查（kebab-case）---"
echo ""

# 收集 TARGET_DIR 下所有 .md 文件（递归）
while IFS= read -r -d '' md_file; do
    # 提取文件名（不含路径）
    fname=$(basename "$md_file")
    # 计算相对于 TARGET_DIR 的相对路径用于显示
    rel_path="${md_file#${TARGET_DIR}/}"
    if is_kebab_case "$fname"; then
        echo "  [PASS] $rel_path"
        ((PASS_COUNT++))
    else
        echo "  [FAIL] $rel_path — 文件名不符合 kebab-case 规范"
        ((FAIL_COUNT++))
    fi
done < <(find "$TARGET_DIR" -type f -name "*.md" -print0 2>/dev/null)

echo ""

# ============================================================
# 汇总结果
# ============================================================
echo "========================================"
echo "  验证结果汇总"
echo "========================================"
echo "  [PASS] 通过：$PASS_COUNT"
echo "  [FAIL] 失败：$FAIL_COUNT"
echo "  [WARN] 警告：$WARN_COUNT"
echo "========================================"

# ============================================================
# 设置退出码
# ============================================================
if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 2
elif [ "$WARN_COUNT" -gt 0 ]; then
    exit 1
else
    exit 0
fi
