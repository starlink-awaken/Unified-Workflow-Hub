<div align="center">

# Unified-Workflow-Hub

**统一工作流中心 - 整合感知、思考、规划、执行、验证、复盘六大子系统**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub stars](https://img.shields.io/github/stars/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/network)
[![GitHub issues](https://img.shields.io/github/issues/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/issues)
[![Version](https://img.shields.io/badge/version-1.0.0-blue)](https://github.com/yourusername/Unified-Workflow-Hub/releases)

[English](./README.md) | [中文文档](./README.md)

</div>

---

## 📋 简介

Unified-Workflow-Hub 是一个统一的AI能力编排平台，整合了6大核心子系统，为AI工作流提供完整的解决方案。

### 核心特性

- 🎯 **统一入口** - 一个Skill解决所有AI能力需求
- 🧭 **智能路由** - 自动分析意图，路由到最合适的子系统
- 🔄 **完整工作流** - 支持从思考到复盘的完整闭环
- 🔀 **灵活组合** - 各子系统可独立使用，也可组合使用
- 🛡️ **容错降级** - 完善的错误处理和降级机制
- 💾 **状态管理** - 跨会话持久化 + 断点续传

---

## 🏗️ 系统架构

```
                         ┌──────────────────────────────────────────┐
                         │         Unified-Workflow-Hub            │
                         │            (统一入口 + 智能路由)        │
                         └────────────────────┬───────────────────┘
                                                │
    ┌─────────────┬─────────────┬────────────┼─────────────┬─────────────┐
    │             │             │            │             │             │
    ▼             ▼             ▼            ▼             ▼             ▼
┌─────────┐  ┌─────────┐  ┌──────────┐┌──────────┐┌──────────┐┌──────────┐
│Perception│  │Thinking │  │Planning  ││Execution ││Verification││Reflection│
│ System   │  │System   │  │System    ││System    ││System     ││ System   │
└─────────┘  └─────────┘  └──────────┘└──────────┘└──────────┘└──────────┘
        │             │             │            │             │             │
        └─────────────┴─────────────┴────────────┴─────────────┴─────────────┘
                                       │
                              ┌────────▼────────┐
                              │  State Manager   │
                              │   状态管理        │
                              └─────────────────┘
```

---

## 🚀 快速开始

### 安装

```bash
# 克隆项目
git clone https://github.com/yourusername/Unified-Workflow-Hub.git

# 复制到 Claude Code Skills 目录
cp -r Unified-Workflow-Hub ~/.claude/skills/
```

### 使用

```
# 通过统一入口，自动路由到合适工作流
→ Unified-Workflow-Hub

# 直接调用子系统能力
→ ThinkingSystem/FirstPrinciples
→ PlanningSystem/TaskDecomposition
→ VerificationSystem/CodeVerification
```

---

## 📊 能力矩阵

### 39个可直接调用的能力

| 子系统 | 能力数 | 说明 |
|--------|--------|------|
| PerceptionSystem (AggreResearch) | 12 | 搜索、调研、索引、抓取、OSINT |
| ThinkingSystem | 6 | 第一性原理、辩论、创意、风险分析 |
| PlanningSystem | 6 | 分解、依赖、时间、资源、风险、完整计划 |
| ExecutionSystem | 7 | 执行、进度、状态、异常、完成、并行、监控 |
| VerificationSystem | 4 | 代码、逻辑、质量、结果验证 |
| ReflectionSystem | 4 | 复盘、事件、原则、沉淀 |

---

## 🔀 工作流

### 5套核心工作流

| 复杂度 | 工作流 | 流程 | 触发场景 |
|--------|--------|------|----------|
| ⭐ | QuickCheckWorkflow | 意图→验证→结果 | "检查一下" |
| ⭐⭐ | ThinkPlanWorkflow | 思考→规划 | "思考怎么做" |
| ⭐⭐⭐ | ExecuteVerifyWorkflow | 规划→执行→验证 | "做一下然后检查" |
| ⭐⭐⭐⭐ | AnalysisPlanWorkflow | 深度感知→多角度→完整规划 | "深入分析" |
| ⭐⭐⭐⭐⭐ | FullCycleWorkflow | 感知→思考→规划→执行→验证→复盘 | "从头到尾" |

---

## 📁 项目结构

```
Unified-Workflow-Hub/
├── LICENSE                    # MIT许可证
├── README.md                  # 项目说明
├── CONTRIBUTING.md            # 贡献指南
├── CHANGELOG.md               # 变更日志
├── CODE_OF_CONDUCT.md         # 行为准则
├── .gitignore                 # Git忽略文件
└── skill/
    ├── SKILL.md              # 主入口
    └── Workflows/            # 工作流目录
        ├── QuickCheckWorkflow.md
        ├── ThinkPlanWorkflow.md
        ├── ExecuteVerifyWorkflow.md
        ├── AnalysisPlanWorkflow.md
        └── FullCycleWorkflow.md
```

---

## 🤝 贡献

欢迎贡献！请阅读 [CONTRIBUTING.md](CONTRIBUTING.md) 了解如何参与贡献。

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/amazing-feature`)
3. 提交你的修改 (`git commit -m 'feat: add amazing feature'`)
4. 推送分支 (`git push origin feature/amazing-feature`)
5. 创建 Pull Request

---

## 📝 更新日志

查看 [CHANGELOG.md](CHANGELOG.md) 了解所有更新。

---

## 📜 许可证

本项目基于 MIT 许可证开源 - 查看 [LICENSE](LICENSE) 了解详情。

---

## 📧 联系方式

- 问题反馈：使用 [GitHub Issues](https://github.com/yourusername/Unified-Workflow-Hub/issues)
- 功能建议：使用 [GitHub Discussions](https://github.com/yourusername/Unified-Workflow-Hub/discussions)

---

<div align="center">

Made with ❤️ by Unified-Workflow-Hub Team

</div>
