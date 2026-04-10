#!/bin/bash

# Skill 结构验证脚本
# 用法: ./validate.sh [skill-path]
# 如果不指定路径，则验证当前目录

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 检查路径
if [ -n "$1" ]; then
    SKILL_PATH="$1"
else
    SKILL_PATH="$(pwd)"
fi

SKILL_NAME=$(basename "$SKILL_PATH")

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "              🔍 Skill 结构验证报告"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo "Skill 名称: $SKILL_NAME"
echo "验证路径: $SKILL_PATH"
echo "验证时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""
echo "───────────────────────────────────────────────────────────"
echo ""

# 初始化计数器
ERRORS=0
WARNINGS=0

# 检查函数
check_file() {
    local file="$1"
    local required="$2"
    local path="$SKILL_PATH/$file"

    if [ -f "$path" ]; then
        echo -e "${GREEN}✅${NC} $file        - 存在且可读"
        return 0
    else
        if [ "$required" = "required" ]; then
            echo -e "${RED}❌${NC} $file        - 不存在${RED}（必需）${NC}"
            ((ERRORS++))
            return 1
        else
            echo -e "${YELLOW}⚠️${NC} $file        - 不存在（可选）"
            ((WARNINGS++))
            return 1
        fi
    fi
}

check_dir() {
    local dir="$1"
    local path="$SKILL_PATH/$dir"

    if [ -d "$path" ]; then
        echo -e "${GREEN}✅${NC} $dir/       - 目录存在"
        return 0
    else
        echo -e "${YELLOW}⚠️${NC} $dir/       - 目录不存在"
        ((WARNINGS++))
        return 1
    fi
}

# 1. 检查 SKILL.md (必需)
echo "📄 检查核心文件..."
if check_file "SKILL.md" "required"; then
    # 检查 frontmatter
    if grep -q "^---" "$SKILL_PATH/SKILL.md" 2>/dev/null; then
        if grep -q "^name:" "$SKILL_PATH/SKILL.md" 2>/dev/null; then
            echo -e "${GREEN}✅${NC} Frontmatter     - name 已定义"
        else
            echo -e "${RED}❌${NC} Frontmatter     - 缺少 name 字段${NC}"
            ((ERRORS++))
        fi

        if grep -q "^description:" "$SKILL_PATH/SKILL.md" 2>/dev/null; then
            echo -e "${GREEN}✅${NC} Frontmatter     - description 已定义"
        else
            echo -e "${RED}❌${NC} Frontmatter     - 缺少 description 字段${NC}"
            ((ERRORS++))
        fi
    else
        echo -e "${RED}❌${NC} Frontmatter     - 未找到 YAML frontmatter${NC}"
        ((ERRORS++))
    fi
fi

echo ""

# 2. 检查可选文件
echo "📋 检查模板文件..."
check_file "template.md" "optional"
echo ""

# 3. 检查目录结构
echo "📁 检查目录结构..."
check_dir "examples"
check_dir "scripts"
echo ""

# 4. 检查子目录内容
echo "📂 检查子目录内容..."
if [ -d "$SKILL_PATH/examples" ]; then
    if [ -f "$SKILL_PATH/examples/sample.md" ]; then
        echo -e "${GREEN}✅${NC} examples/sample.md - 存在"
    else
        echo -e "${YELLOW}⚠️${NC} examples/sample.md - 不存在（建议添加）"
        ((WARNINGS++))
    fi
fi

if [ -d "$SKILL_PATH/scripts" ]; then
    if [ -f "$SKILL_PATH/scripts/validate.sh" ]; then
        if [ -x "$SKILL_PATH/scripts/validate.sh" ]; then
            echo -e "${GREEN}✅${NC} scripts/validate.sh - 存在且可执行"
        else
            echo -e "${YELLOW}⚠️${NC} scripts/validate.sh - 存在但不可执行"
            ((WARNINGS++))
        fi
    else
        echo -e "${YELLOW}⚠️${NC} scripts/validate.sh - 不存在"
        ((WARNINGS++))
    fi
fi

echo ""
echo "───────────────────────────────────────────────────────────"
echo ""

# 5. 总结
echo "📊 验证结果汇总"
echo ""

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}                   ✅ 所有检查通过${NC}"
    echo -e "${GREEN}═══════════════════════════════════════════════════════════${NC}"
    echo ""
    echo "Skill [$SKILL_NAME] 结构完整，可以正常使用。"
    echo ""
    echo "测试命令: /$SKILL_NAME"
    exit 0
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}═══════════════════════════════════════════════════════════${NC}"
    echo -e "${YELLOW}                   ⚠️  存在警告${NC}"
    echo -e "${YELLOW}═══════════════════════════════════════════════════════════${NC}"
    echo ""
    echo "警告数量: $WARNINGS"
    echo "Skill 可以正常使用，但建议完善可选内容。"
    echo ""
    echo "测试命令: /$SKILL_NAME"
    exit 0
else
    echo -e "${RED}═══════════════════════════════════════════════════════════${NC}"
    echo -e "${RED}                   ❌ 发现错误${NC}"
    echo -e "${RED}═══════════════════════════════════════════════════════════${NC}"
    echo ""
    echo "错误数量: $ERRORS"
    echo "警告数量: $WARNINGS"
    echo ""
    echo "请修复以上错误后再使用此 Skill。"
    exit 1
fi
