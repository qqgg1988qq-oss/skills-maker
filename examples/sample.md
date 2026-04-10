# Skills Maker 使用示例

## 示例1：创建用户级 Skill

### 用户输入

```
/skills-maker
```

### 交互过程

```
═══════════════════════════════════════════════════════════
                    🛠️  Skill 创建器
═══════════════════════════════════════════════════════════

你要创建什么级别的 Skill？

  [1] 用户级 (User)
      位置：~/.claude/skills/{skill-name}/
      适用范围：所有项目

  [2] 项目级 (Project)
      位置：{current-project}/.claude/skills/{skill-name}/
      适用范围：仅当前项目

请输入选项 (1 或 2)：1

───────────────────────────────────────────────────────────

请输入 Skill 名称：

code-reviewer

───────────────────────────────────────────────────────────

请简要描述这个 Skill 的用途（直接回车跳过）：

代码审查专家，分析代码变更并提供质量建议

═══════════════════════════════════════════════════════════
                      📋 创建确认
═══════════════════════════════════════════════════════════

级别：用户级
名称：code-reviewer
路径：~/.claude/skills/code-reviewer
描述：代码审查专家，分析代码变更并提供质量建议

将创建以下文件结构：

code-reviewer/
├── SKILL.md
├── template.md
├── examples/
│   └── sample.md
└── scripts/
    └── validate.sh

确认创建？([y]es / [n]o / [e]dit)：y

═══════════════════════════════════════════════════════════
                      ✅ 创建成功
═══════════════════════════════════════════════════════════

Skill [code-reviewer] 已创建！

📁 位置：~/.claude/skills/code-reviewer

📝 下一步操作：

  1. 编辑 SKILL.md
     code ~/.claude/skills/code-reviewer/SKILL.md

  2. 编辑 template.md
     code ~/.claude/skills/code-reviewer/template.md

  3. 添加使用示例
     code ~/.claude/skills/code-reviewer/examples/sample.md

  4. 验证 Skill
     ~/.claude/skills/code-reviewer/scripts/validate.sh

  5. 测试 Skill
     /code-reviewer

═══════════════════════════════════════════════════════════
```

### 生成的文件

**SKILL.md:**
```markdown
---
name: code-reviewer
description: |
  代码审查专家，分析代码变更并提供质量建议

  触发场景：
  - "帮我审查这段代码"
  - "看看这个PR有什么问题"
  - 任何代码审查、质量检查请求

  输出：结构化的审查报告，包含问题严重级别和改进建议
origin: user
---

# 代码审查助手

## 核心能力

### 代码质量检查
...
```

---

## 示例2：创建项目级 Skill

### 用户输入

```
/skills-maker
```

### 选择项目级

```
请输入选项 (1 或 2)：2

请输入 Skill 名称：myproject-helper

请简要描述这个 Skill 的用途（直接回车跳过）：
专门处理 myproject 的特定任务
```

### 创建结果

```
Skill [myproject-helper] 已创建！

📁 位置：/Users/chouchou/projects/myproject/.claude/skills/myproject-helper

📝 下一步操作：
...
```

---

## 示例3：验证已创建的 Skill

### 运行验证脚本

```bash
~/.claude/skills/code-reviewer/scripts/validate.sh
```

### 输出

```
═══════════════════════════════════════════════════════════
              🔍 Skill 结构验证报告
═══════════════════════════════════════════════════════════

Skill 名称: code-reviewer
验证时间: 2026-04-10 10:30:15

✅ SKILL.md        - 存在且可读
✅ Frontmatter     - name 和 description 已定义
✅ template.md     - 存在
✅ examples/       - 目录存在
✅ examples/sample.md - 存在
✅ scripts/        - 目录存在
✅ scripts/validate.sh - 存在且可执行

═══════════════════════════════════════════════════════════
                   ✅ 所有检查通过
═══════════════════════════════════════════════════════════

Skill [code-reviewer] 结构完整，可以正常使用。

测试命令: /code-reviewer
```

---

## 示例4：完整的 Skill 使用流程

### 第1步：创建 Skill

```
/skills-maker
→ 选择用户级
→ 输入名称：todo-analyzer
→ 输入描述：分析待办事项列表并提供优先级建议
→ 确认创建
```

### 第2步：编辑 SKILL.md

```bash
code ~/.claude/skills/todo-analyzer/SKILL.md
```

编辑内容，添加具体的能力描述和使用说明。

### 第3步：编辑 template.md

```bash
code ~/.claude/skills/todo-analyzer/template.md
```

添加任务分析的模板格式。

### 第4步：验证

```bash
~/.claude/skills/todo-analyzer/scripts/validate.sh
```

### 第5步：测试使用

```
/todo-analyzer

请分析我的待办事项：
1. 修复登录bug
2. 更新文档
3. 重构代码
4. 回复客户邮件
```

---

## 常见问题

### Q: 用户级和项目级有什么区别？

**用户级**：
- 位置：`~/.claude/skills/`
- 所有项目都可以使用
- 适合通用工具（如代码审查、文档生成）

**项目级**：
- 位置：`{project}/.claude/skills/`
- 只有当前项目可以使用
- 适合项目特定任务（如处理项目特有的配置）

### Q: Skill 名称有什么限制？

- 只能使用小写字母、数字和连字符
- 不能以数字开头
- 不能包含空格或特殊字符
- 同一级别内不能重复

### Q: 创建后可以修改吗？

可以，直接编辑对应的文件即可。修改后可能需要重启 Claude Code 才能生效。

### Q: 如何删除 Skill？

直接删除对应的目录：

```bash
# 用户级
rm -rf ~/.claude/skills/my-skill

# 项目级
rm -rf ./.claude/skills/my-skill
```
