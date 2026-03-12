# 贡献指南

感谢你考虑为 Unified-Workflow-Hub 做出贡献！🎉

本指南旨在帮助你了解如何高效地参与项目开发，共同打造一个世界级的 AI 能力编排平台。

## 📋 目录

- [行为准则](#行为准则)
- [贡献方式](#贡献方式)
- [开发环境设置](#开发环境设置)
- [开发工作流](#开发工作流)
- [代码规范](#代码规范)
- [文档规范](#文档规范)
- [测试指南](#测试指南)
- [提交规范](#提交规范)
- [审查流程](#审查流程)
- [常见问题](#常见问题)

---

## 行为准则

本项目采用 [Contributor Covenant 行为准则](CODE_OF_CONDUCT.md)。请确保你已阅读并遵守以下核心原则：

- 🤝 保持友好、包容和尊重的态度
- 💬 使用建设性的沟通方式
- 🌍 欢迎不同背景和经验水平的贡献者
- ⚠️ 发现不当行为请及时报告

---

## 贡献方式

你可以选择以下任何一种方式参与：

| 方式 | 说明 | 难度 |
|------|------|------|
| 🐛 **报告 Bug** | 发现并报告问题 | ⭐ |
| 💡 **功能建议** | 提出新功能想法 | ⭐⭐ |
| 📝 **改进文档** | 修正错误、补充内容、翻译 | ⭐⭐ |
| 💻 **提交代码** | 修复 Bug、实现功能 | ⭐⭐⭐ |
| 🧪 **编写测试** | 增加测试覆盖率 | ⭐⭐⭐ |
| 🔍 **代码审查** | 审查他人的 PR | ⭐⭐⭐ |
| 📣 **推广项目** | 分享使用经验、撰写教程 | ⭐⭐ |

---

## 开发环境设置

### 前置要求

- Git（版本控制）
- 文本编辑器或 IDE（推荐 VS Code）
- Claude Code 或兼容环境（用于测试）

### 步骤

```bash
# 1. Fork 项目
# 在 GitHub 上点击 Fork 按钮

# 2. 克隆到本地
git clone https://github.com/YOUR_USERNAME/Unified-Workflow-Hub.git
cd Unified-Workflow-Hub

# 3. 添加上游仓库（保持同步）
git remote add upstream https://github.com/yourusername/Unified-Workflow-Hub.git

# 4. 验证配置
git remote -v
# 应该看到 origin (你的 fork) 和 upstream (原始仓库)
```

### 项目结构

```
Unified-Workflow-Hub/
├── skill/                    # Skill 核心文件
│   ├── SKILL.md              # 主入口
│   └── Workflows/            # 工作流定义
├── docs/                     # 文档目录
├── scripts/                  # 工具脚本
├── tests/                    # 测试用例
└── .github/                  # GitHub 配置
```

---

## 开发工作流

### 1. 创建分支

```bash
# 保持主分支同步
git checkout main
git pull upstream main

# 创建功能分支
git checkout -b feature/your-feature-name

# 或修复分支
git checkout -b fix/bug-description
```

**分支命名规范**:

| 类型 | 前缀 | 示例 |
|------|------|------|
| 新功能 | `feature/` | `feature/add-new-workflow` |
| Bug 修复 | `fix/` | `fix/routing-error` |
| 文档更新 | `docs/` | `docs/update-readme-examples` |
| 重构 | `refactor/` | `refactor/simplify-routing-logic` |
| 测试 | `test/` | `test/add-integration-tests` |
| 其他 | `chore/` | `chore/update-dependencies` |

### 2. 进行修改

**修改原则**:

- ✅ 保持代码/文档风格一致
- ✅ 小步提交，频繁提交
- ✅ 每个提交只做一件事
- ✅ 写清晰的提交信息

**文档修改**:

```bash
# 编辑文件
code README.md  # 或使用你喜欢的编辑器

# 检查 Markdown 格式
npx markdownlint-cli2 "*.md"

# 检查链接
npx markdown-link-check README.md
```

### 3. 验证修改

```bash
# 运行验证脚本
./scripts/validate.sh

# 检查 Markdown 格式
./scripts/lint.sh

# 运行测试（如有）
npm test
# 或
pytest tests/
```

### 4. 提交修改

```bash
# 添加修改的文件
git add .

# 或者选择性添加
git add path/to/file.md

# 提交（遵循提交规范）
git commit -m "feat: add new workflow"
```

### 5. 推送分支

```bash
# 推送到你的 fork
git push origin feature/your-feature-name
```

### 6. 创建 Pull Request

1. 访问你的 fork 页面
2. 点击 "New Pull Request"
3. 选择分支：`feature/your-feature-name` → `main`
4. 填写 PR 描述（使用 PR 模板）
5. 提交 PR

---

## 代码规范

### Markdown 规范

```markdown
# 标题使用 # 符号
## 二级标题
### 三级标题

**粗体** 用于强调
*斜体* 用于引用

- 无序列表
- 使用短横线

1. 有序列表
2. 使用数字

[链接文本](URL)

![图片描述](图片 URL)

```bash
# 代码块指定语言
code here
```

| 表格 | 对齐 |
|------|------|
| 左对齐 | 右对齐 |
| :--- | ---: |
| 内容 | 内容 |
```

### 文档风格

- 使用简洁、清晰的中文
- 技术术语保持英文（如 Workflow、Capability）
- 示例代码要完整、可运行
- 图表使用 Mermaid 或 ASCII art

### 命名规范

| 类型 | 规范 | 示例 |
|------|------|------|
| 能力名 | PascalCase | `FirstPrinciples` |
| 工作流名 | PascalCase + Workflow | `QuickCheckWorkflow` |
| 文件名 | PascalCase + .md | `FullCycleWorkflow.md` |
| 变量名 | camelCase | `workflowName` |
| 常量名 | UPPER_SNAKE_CASE | `MAX_RETRY_COUNT` |

---

## 文档规范

### README 结构

```markdown
# 标题

简短描述

## 概述

功能说明

## 安装

步骤说明

## 使用

使用示例

## API

接口说明

## 示例

完整示例

## 故障排除

常见问题
```

### 注释规范

```markdown
<!-- 使用 HTML 注释说明复杂逻辑 -->
<!-- TODO: 待完成的功能 -->
<!-- FIXME: 需要修复的问题 -->
<!-- NOTE: 重要提示 -->
```

### 图表规范

使用 Mermaid 绘制流程图：

```mermaid
graph TD
    A[开始] --> B{条件判断}
    B -->|是 | C[执行 A]
    B -->|否 | D[执行 B]
    C --> E[结束]
    D --> E
```

---

## 测试指南

### 测试类型

| 类型 | 说明 | 位置 |
|------|------|------|
| 单元测试 | 测试单个能力 | `tests/unit/` |
| 集成测试 | 测试能力组合 | `tests/integration/` |
| E2E 测试 | 测试完整工作流 | `tests/e2e/` |

### 测试用例模板

```markdown
# 测试用例：[能力/工作流名称]

## 前置条件

- 条件 1
- 条件 2

## 测试步骤

1. 步骤 1
2. 步骤 2

## 预期结果

- 结果 1
- 结果 2

## 实际结果

[填写实际结果]

## 状态

- [ ] 通过
- [ ] 失败
- [ ] 跳过
```

### 运行测试

```bash
# 运行所有测试
./scripts/test.sh

# 运行特定测试
./scripts/test.sh --filter QuickCheck

# 生成覆盖率报告
./scripts/coverage.sh
```

---

## 提交规范

### Conventional Commits

遵循 [Conventional Commits](https://www.conventionalcommits.org/) 规范：

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### 类型说明

| Type | 说明 | 示例 |
|------|------|------|
| `feat` | 新功能 | `feat(workflow): add FullCycleWorkflow` |
| `fix` | Bug 修复 | `fix(router): resolve routing issue` |
| `docs` | 文档更新 | `docs(readme): update installation steps` |
| `style` | 格式调整 | `style(markdown): fix formatting` |
| `refactor` | 重构 | `refactor(skill): simplify routing logic` |
| `test` | 测试 | `test(workflow): add e2e tests` |
| `chore` | 其他 | `chore(deps): update dependencies` |

### 提交信息模板

```
feat(workflow): add new AnalysisPlanWorkflow

- Add deep research capability
- Add multi-angle thinking
- Add comprehensive planning
- Add error handling and fallback

Closes #123
```

### 提交前检查清单

- [ ] 代码/文档通过 lint 检查
- [ ] 测试通过（如适用）
- [ ] 提交信息符合规范
- [ ] 关联 Issue（如适用）

---

## 审查流程

### PR 审查清单

审查者将检查以下内容：

- [ ] 代码/文档质量
- [ ] 测试覆盖率
- [ ] 文档完整性
- [ ] 性能影响
- [ ] 安全性考虑
- [ ] 向后兼容性

### 审查响应时间

- 工作日：24 小时内
- 周末/节假日：48 小时内

### 合并策略

- 至少 1 个审查者批准
- 所有 CI 检查通过
- 无冲突
- 使用 Squash and Merge（保持历史清晰）

---

## 常见问题

### Q: 我可以修改多个文件吗？

A: 可以，但建议将大型修改拆分为多个小 PR，便于审查。

### Q: 我的 PR 多久能被审查？

A: 通常在 24-48 小时内。如果超过这个时间，可以在 PR 中 @maintainer。

### Q: 如何保持我的分支与主分支同步？

```bash
git fetch upstream
git rebase upstream/main
```

### Q: 我可以提交 Breaking Change 吗？

A: 可以，但需要：
1. 在提交信息中标注 `BREAKING CHANGE`
2. 在 PR 描述中详细说明迁移指南
3. 获得核心维护者的批准

### Q: 如何成为维护者？

A: 持续贡献高质量代码，积极参与社区，现有维护者会邀请你加入。

---

## 联系方式

- 📧 邮箱：support@example.com
- 💬 Discord: [加入社区](https://discord.gg/your-community)
- 🐦 Twitter: [@YourProject](https://twitter.com/your-project)

---

## 致谢

感谢所有为这个项目做出贡献的人！

[![Contributors](https://contrib.rocks/image?repo=yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/graphs/contributors)

---

<div align="center">

**Happy Contributing! 🚀**

[🔝 返回顶部](#-目录)

</div>
