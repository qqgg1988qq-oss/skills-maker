# Skills Maker

一个用于快速创建 Claude Code Skills 的 Skill。

## 功能

当你使用 `/skills-maker` 时，它会：

1. **询问级别**：用户级 (`~/.claude/skills/`) 或 项目级 (`./.claude/skills/`)
2. **询问名称**：Skill 名称（小写字母+连字符）
3. **询问描述**：Skill 用途（可选）
4. **创建结构**：生成完整的 Skill 目录和文件
5. **提供指引**：显示编辑和测试命令

## 安装

### 方法1：直接复制

```bash
# 用户级安装（所有项目可用）
cp -r skills-maker ~/.claude/skills/

# 验证安装
ls ~/.claude/skills/skills-maker/
```

### 方法2：Git 克隆

```bash
cd ~/.claude/skills/
git clone https://github.com/qqgg1988qq/skills-maker.git
```

## 使用方法

```bash
# 启动 Skills Maker
/skills-maker
```

然后按照交互提示完成创建。

## 生成的文件结构

```
my-skill/
├── SKILL.md           # 主要说明（必需）
├── template.md        # Claude 要填写的模板
├── examples/
│   └── sample.md      # 显示预期格式的示例输出
└── scripts/
    └── validate.sh    # Claude 可以执行的脚本
```

## 验证 Skill

```bash
~/.claude/skills/my-skill/scripts/validate.sh
```

## 示例

### 创建用户级 Skill

```
/skills-maker
→ 选择: 1 (用户级)
→ 名称: code-reviewer
→ 描述: 代码审查专家
→ 确认创建
```

输出：
```
═══════════════════════════════════════════════════════════
                      ✅ 创建成功
═══════════════════════════════════════════════════════════

Skill [code-reviewer] 已创建！

📁 位置：~/.claude/skills/code-reviewer

📝 下一步操作：

  1. 编辑 SKILL.md
  2. 编辑 template.md
  3. 运行验证脚本
  4. 测试 Skill: /code-reviewer
```

## 参考文档

- [Claude Code Skills 文档](https://code.claude.com/docs/skills)

## 许可证

MIT
