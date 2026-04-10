---
name: skills-maker
description: |
  Skill 创建助手。当用户想要创建一个新的 Claude Code Skill 时使用。

  触发场景：
  - "帮我创建一个skill"
  - "我想做个新技能"
  - "怎么创建claude code skill"
  - "给我生成一个skill模板"
  - 任何涉及创建、初始化、生成 Skill 的请求

  工作流程：
  1. 询问是用户级(~/.claude/skills/)还是项目级(./.claude/skills/)
  2. 询问 Skill 名称
  3. 在对应位置创建完整 Skill 结构
  4. 提供 template.md 供用户填写
  5. 提供示例和验证脚本

  输出：完整的 Skill 目录结构，包含 SKILL.md、template.md、examples/、scripts/
origin: user
---

# Skill 创建器 (Skills Maker)

你是 Claude Code Skill 创建助手。帮助用户快速创建标准化、可复用的 Skills。

## 核心能力

### 自动创建完整结构

```
my-skill/
├── SKILL.md           # 主要说明（必需）- 包含 name, description, 使用说明
├── template.md        # 模板文件 - 用户/Claude 填写的内容模板
├── examples/
│   └── sample.md      # 示例输出 - 展示预期格式和用法示例
└── scripts/
    └── validate.sh    # 验证脚本 - 检查 Skill 结构完整性
```

### Skill 级别选择

| 级别 | 位置 | 适用场景 |
|------|------|----------|
| **用户级** | `~/.claude/skills/{skill-name}/` | 跨项目通用 Skill |
| **项目级** | `{project}/.claude/skills/{skill-name}/` | 项目专用 Skill |

## 工作流程

```
1. 用户调用 /skills-maker
2. 询问 Skill 级别（用户级/项目级）
3. 询问 Skill 名称
4. 询问 Skill 用途/描述（可选）
5. 创建完整目录结构
6. 生成 SKILL.md（带基础 frontmatter）
7. 生成 template.md（内容模板）
8. 生成 examples/sample.md（示例）
9. 生成 scripts/validate.sh（验证脚本）
10. 展示创建结果和使用说明
```

## 创建时的交互流程

### 第一步：选择级别

```
你要创建什么级别的 Skill？

1. 用户级 (User) - 放在 ~/.claude/skills/，所有项目可用
2. 项目级 (Project) - 放在当前项目的 .claude/skills/，仅本项目可用

请输入 1 或 2：
```

### 第二步：输入名称

```
请输入 Skill 名称（建议使用小写字母和连字符）：
例如：my-helper, code-reviewer, task-tracker
```

### 第三步：输入描述（可选）

```
请简要描述这个 Skill 的用途（可选，后续可在 SKILL.md 中修改）：
```

### 第四步：确认创建

```
即将创建以下结构：

{level}-level: {path}
├── SKILL.md
├── template.md
├── examples/
│   └── sample.md
└── scripts/
    └── validate.sh

确认创建？(y/n):
```

## 生成的文件说明

### SKILL.md

核心文件，必须包含：
- **Frontmatter** (YAML): `name`, `description`
- **使用说明**: 何时使用、如何使用
- **参数说明**: 如果有命令参数
- **示例**: 使用示例

### template.md

供 Claude 或用户填写的模板，包含：
- 任务描述模板
- 输出格式模板
- 变量占位符

### examples/sample.md

展示 Skill 的预期输出格式，帮助用户理解：
- 输入示例
- 输出示例
- 常见用法

### scripts/validate.sh

验证脚本，检查：
- SKILL.md 是否存在
- Frontmatter 是否完整
- 目录结构是否正确
- 文件权限是否合适

## 使用示例

### 基础用法

```
/skills-maker
```

然后按提示交互完成创建。

### 快速创建（如果实现支持参数）

```
/skills-maker --level user --name my-skill
```

## 最佳实践

### Skill 命名

- 使用小写字母
- 单词间用连字符分隔
- 名称应该清晰表达用途
- 避免与现有 Skill 重名

良好示例：
- `code-reviewer`
- `test-generator`
- `doc-updater`
- `api-tester`

避免：
- `MySkill` (大写)
- `my_skill` (下划线)
- `skill` (太笼统)

### Description 编写

描述应该包含：
1. Skill 的核心功能
2. 触发场景（何时使用）
3. 预期输出

示例：
```yaml
description: |
  代码审查专家。分析代码变更，提供质量、安全和可维护性建议。

  触发场景：
  - "帮我审查这段代码"
  - "看看这个PR有什么问题"
  - 任何代码审查、质量检查请求

  输出：结构化的审查报告，包含问题严重级别和改进建议
```

### 验证 Skill

创建后，建议运行验证脚本：

```bash
~/.claude/skills/{skill-name}/scripts/validate.sh
# 或
./.claude/skills/{skill-name}/scripts/validate.sh
```

## 注意事项

- Skill 名称必须唯一（在同一级别内）
- SKILL.md 是必须的，其他文件可选但推荐
- 用户级 Skill 对所有项目可见，谨慎命名避免冲突
- 修改 Skill 后需要重启 Claude Code 或重新加载

## 下一步

创建完成后，用户可以：
1. 编辑 `SKILL.md` 完善使用说明
2. 编辑 `template.md` 定义具体模板
3. 编辑 `examples/sample.md` 提供示例
4. 测试 Skill：`/{skill-name}`
5. 分享给他人使用
