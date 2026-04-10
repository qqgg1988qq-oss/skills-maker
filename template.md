# Skill 内容模板

## 交互流程模板

### 第一步：选择 Skill 级别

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

请输入选项 (1 或 2)：_[等待输入]_
```

### 第二步：输入 Skill 名称

```
───────────────────────────────────────────────────────────

请输入 Skill 名称：

要求：
  • 小写字母和连字符
  • 简洁明了
  • 避免与现有 Skill 冲突

示例：code-reviewer, task-tracker, doc-generator

名称：_[等待输入]_
```

### 第三步：输入描述（可选）

```
───────────────────────────────────────────────────────────

请简要描述这个 Skill 的用途（直接回车跳过）：

描述：_[等待输入]_
```

### 第四步：确认并创建

```
═══════════════════════════════════════════════════════════
                      📋 创建确认
═══════════════════════════════════════════════════════════

级别：{user-level}
名称：{skill-name}
路径：{full-path}
描述：{description}

将创建以下文件结构：

{skill-name}/
├── SKILL.md              # 主要说明文件
├── template.md           # 内容模板
├── examples/
│   └── sample.md         # 使用示例
└── scripts/
    └── validate.sh       # 验证脚本

确认创建？([y]es / [n]o / [e]dit)：_[等待输入]_
```

### 第五步：创建完成

```
═══════════════════════════════════════════════════════════
                      ✅ 创建成功
═══════════════════════════════════════════════════════════

Skill [{skill-name}] 已创建！

📁 位置：{full-path}

📝 下一步操作：

  1. 编辑 SKILL.md
     {editor-command} {full-path}/SKILL.md

  2. 编辑 template.md
     {editor-command} {full-path}/template.md

  3. 添加使用示例
     {editor-command} {full-path}/examples/sample.md

  4. 验证 Skill
     {full-path}/scripts/validate.sh

  5. 测试 Skill
     /{skill-name}

═══════════════════════════════════════════════════════════
```

## SKILL.md 模板内容

```markdown
---
name: {skill-name}
description: |
  {description}

  触发场景：
  - "触发词1"
  - "触发词2"
  - 任何涉及 xxx 的请求

  输出：{output-description}
origin: user
---

# {Skill-Title}

## 核心能力

### 功能1

描述功能1的具体作用。

### 功能2

描述功能2的具体作用。

## 工作流程

```
1. 步骤一
2. 步骤二
3. 步骤三
```

## 输出格式

ALWAYS使用以下格式输出：

```markdown
## 结果标题

- **字段1**: 值1
- **字段2**: 值2

## 详细内容
...
```

## 使用示例

### 示例1：基本用法

输入：
```
/{skill-name} 参数
```

输出：
```
预期输出格式...
```

## 注意事项

- 注意点1
- 注意点2
```

## 验证检查清单

创建完成后，确认以下事项：

- [ ] SKILL.md 包含完整的 frontmatter (name, description)
- [ ] description 包含触发场景说明
- [ ] 有清晰的使用示例
- [ ] 输出格式已定义
- [ ] 验证了脚本可执行权限
- [ ] 测试了 Skill 可以正常加载
