# Contributing to Unified-Workflow-Hub

感谢你对本项目感兴趣！我们欢迎各种形式的贡献，包括但不限于：

- 🐛 报告Bug
- 💡 提出新功能建议
- 📝 完善文档
- 💻 提交代码改进
- 🌐 翻译文档
- 📣 推广项目

## 开发环境设置

```bash
# 克隆项目
git clone https://github.com/yourusername/Unified-Workflow-Hub.git
cd Unified-Workflow-Hub

# 查看项目结构
ls -la
```

## 项目结构

```
Unified-Workflow-Hub/
├── LICENSE              # MIT许可证
├── README.md            # 项目说明
├── CONTRIBUTING.md      # 贡献指南
├── CHANGELOG.md        # 变更日志
├── skill/
│   ├── SKILL.md        # 主入口
│   └── Workflows/       # 工作流目录
│       ├── QuickCheckWorkflow.md
│       ├── ThinkPlanWorkflow.md
│       ├── ExecuteVerifyWorkflow.md
│       ├── AnalysisPlanWorkflow.md
│       └── FullCycleWorkflow.md
└── docs/               # 文档目录(可选)
```

## 贡献流程

### 1. Fork项目

点击页面右上角的"Fork"按钮。

### 2. 克隆到本地

```bash
git clone https://github.com/YOUR_USERNAME/Unified-Workflow-Hub.git
cd Unified-Workflow-Hub
```

### 3. 创建分支

```bash
git checkout -b feature/your-feature-name
# 或
git checkout -b fix/bug-description
```

### 4. 进行修改

- 保持代码风格一致
- 添加必要的注释
- 更新相关文档

### 5. 提交修改

```bash
git add .
git commit -m 'feat: add new feature'
# 或
git commit -m 'fix: resolve bug'
```

我们遵循 [Conventional Commits](https://www.conventionalcommits.org/) 规范：

- `feat:` 新功能
- `fix:` Bug修复
- `docs:` 文档更新
- `style:` 代码格式调整
- `refactor:` 代码重构
- `test:` 测试相关
- `chore:` 其他更新

### 6. 推送分支

```bash
git push origin feature/your-feature-name
```

### 7. 创建Pull Request

1. 访问原始仓库
2. 点击 "New Pull Request"
3. 选择你的分支
4. 填写PR描述
5. 提交

## 提交准则

- ✅ 清晰描述你的修改内容
- ✅ 解释为什么需要这个修改
- ✅ 关联相关Issue（如果有）
- ❌ 不要提交大型二进制文件
- ❌ 不要修改不相关的文件

## 问题反馈

### Bug报告

请包含：
- 问题描述
- 复现步骤
- 预期行为
- 实际行为
- 环境信息

### 功能建议

请包含：
- 功能描述
- 使用场景
- 可能的实现方案
- 替代方案

## 行为准则

请阅读并遵守我们的 [Code of Conduct](CODE_OF_CONDUCT.md)（如有）。

## 联系方式

- 问题：使用 GitHub Issues
- 讨论：使用 GitHub Discussions
- 邮箱：example@email.com

---

感谢你的贡献！🎉
