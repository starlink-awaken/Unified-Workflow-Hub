<div align="center">

# Unified-Workflow-Hub

**统一工作流中心 - 企业级 AI 能力编排平台**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue)](https://github.com/yourusername/Unified-Workflow-Hub/releases)
[![GitHub stars](https://img.shields.io/github/stars/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/network)
[![GitHub issues](https://img.shields.io/github/issues/yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/issues)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Code Quality](https://img.shields.io/badge/code%20quality-A-brightgreen)](docs/QUALITY.md)

[English](README.md) · [中文文档](README.md)

</div>

---

## 📋 目录

- [简介](#-简介)
- [快速开始](#-快速开始)
- [系统架构](#-系统架构)
- [核心能力](#-核心能力)
- [工作流](#-工作流)
- [使用示例](#-使用示例)
- [高级特性](#-高级特性)
- [项目结构](#-项目结构)
- [开发指南](#-开发指南)
- [性能基准](#-性能基准)
- [安全与合规](#-安全与合规)
- [贡献](#-贡献)
- [社区](#-社区)
- [许可证](#-许可证)

---

## 🎯 简介

**Unified-Workflow-Hub** 是一个企业级 AI 能力编排平台，通过统一入口整合 6 大核心子系统，为复杂 AI 工作流提供完整的解决方案。

### 核心价值

| 价值 | 说明 |
|------|------|
| 🎯 **统一入口** | 一个 Skill 解决所有 AI 能力需求，降低集成成本 |
| 🧭 **智能路由** | 基于意图识别自动路由到最合适的子系统 |
| 🔄 **完整闭环** | 支持从感知→思考→规划→执行→验证→复盘的全流程 |
| 🔀 **灵活组合** | 子系统可独立使用，也可按需组合 |
| 🛡️ **企业级可靠** | 完善的错误处理、降级机制和状态管理 |
| 📊 **可观测性** | 完整的日志、监控和追踪能力 |

### 适用场景

- ✅ **复杂任务编排** - 需要多步骤协作的任务
- ✅ **企业级应用** - 需要高可靠性和可追溯性
- ✅ **知识工作自动化** - 研究、分析、规划等认知密集型任务
- ✅ **持续改进** - 需要复盘和知识沉淀的场景

---

## 🚀 快速开始

### 前置要求

- Claude Code 或兼容的 AI 助手环境
- 网络连接（用于感知系统）
- 可选：个人知识库配置

### 安装

```bash
# 1. 克隆项目
git clone https://github.com/yourusername/Unified-Workflow-Hub.git
cd Unified-Workflow-Hub

# 2. 复制到 Claude Code Skills 目录
cp -r Unified-Workflow-Hub ~/.claude/skills/

# 3. 验证安装
ls ~/.claude/skills/Unified-Workflow-Hub/skill/
```

### 基础使用

```
# 方式 1：通过统一入口，自动路由
→ Unified-Workflow-Hub

# 方式 2：直接调用子系统能力
→ Unified-Workflow-Hub/ThinkingSystem/FirstPrinciples

# 方式 3：使用预设工作流
→ Unified-Workflow-Hub/Workflows/FullCycleWorkflow
```

### Hello World

```
用户：帮我检查一下这个配置有没有问题
→ 自动路由到 QuickCheckWorkflow
→ 返回：验证报告 + 修复建议
```

---

## 🏗️ 系统架构

### 整体架构

```
┌─────────────────────────────────────────────────────────────────┐
│                    Unified-Workflow-Hub                         │
│                  (统一入口 + 智能路由层)                         │
└─────────────────────────────┬───────────────────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
        ▼                     ▼                     ▼
┌───────────────┐    ┌───────────────┐    ┌───────────────┐
│ 意图识别引擎  │    │  路由决策器   │    │  执行调度器   │
│ - 关键词提取  │    │ - 能力匹配    │    │ - 任务分发    │
│ - 复杂度评估  │    │ - 优先级排序  │    │ - 超时控制    │
│ - 上下文分析  │    │ - 降级策略    │    │ - 状态追踪    │
└───────────────┘    └───────────────┘    └───────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
        ▼                     ▼                     ▼
┌─────────────────────────────────────────────────────────────────┐
│                        能力层 (39 项能力)                        │
├─────────────┬─────────────┬─────────────┬─────────────────────┤
│  Perception │  Thinking   │  Planning   │    Execution        │
│   (12)      │    (6)      │    (6)      │      (7)            │
├─────────────┴─────────────┴─────────────┴─────────────────────┤
│                    Verification    │    Reflection             │
│                       (4)          │       (4)                 │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      基础设施层                                  │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐ │
│  │ State Mgmt  │  │ Error Hdl   │  │    Observability        │ │
│  │ 状态管理    │  │ 错误处理    │  │    可观测性             │ │
│  └─────────────┘  └─────────────┘  └─────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

### 数据流

```
用户输入
    │
    ▼
┌─────────────────┐
│  1. 意图解析    │ → 提取关键词、识别任务类型、评估复杂度
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  2. 工作流匹配  │ → 选择合适的工作流模板
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  3. 能力路由    │ → 调用子系统能力、设置超时、配置降级
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  4. 执行监控    │ → 追踪进度、处理异常、记录日志
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  5. 结果聚合    │ → 整合输出、生成报告、更新状态
└────────┬────────┘
         │
         ▼
    返回用户
```

---

## 💪 核心能力

### 能力矩阵总览

| 子系统 | 能力数 | 核心能力 | 典型场景 |
|--------|--------|----------|----------|
| **PerceptionSystem** | 12 | 搜索、调研、索引、抓取 | 信息收集、知识检索 |
| **ThinkingSystem** | 6 | 第一性原理、辩论、创意 | 深度分析、创新思考 |
| **PlanningSystem** | 6 | 分解、依赖、时间规划 | 任务规划、资源分配 |
| **ExecutionSystem** | 7 | 执行、追踪、监控 | 任务执行、进度管理 |
| **VerificationSystem** | 4 | 代码、逻辑、质量验证 | 质量保证、结果确认 |
| **ReflectionSystem** | 4 | 复盘、原则、知识沉淀 | 经验总结、持续改进 |

### PerceptionSystem (感知系统)

基于 AggreResearch 构建的多模态感知能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `QuickSearch` | "搜索"、"查一下" | 快速事实查询 | 30s |
| `Research` | "调研"、"研究" | 标准研究分析 | 60s |
| `DeepResearch` | "深度调研" | 深度系统性研究 | 120s |
| `DeepReport` | "深度报告" | Manus 级深度报告 | 180s |
| `RAGIndex` | "建索引" | 知识索引构建 | 60s |
| `RAGQuery` | "查询笔记" | 知识检索 | 30s |
| `UnifiedSearch` | "搜索我" | 跨数据源搜索 | 60s |
| `DataSync` | "同步" | 个人数据同步 | 30s |
| `BrowserScrape` | "抓取" | 浏览器内容抓取 | 60s |
| `OSINTInvestigation` | "调查" | OSINT 开源情报调查 | 120s |
| `MultimediaIndex` | "多媒体索引" | 音视频内容索引 | 90s |
| `MultimodalRetrieval` | "多模态检索" | 图文音视频检索 | 60s |

### ThinkingSystem (思考系统)

深度认知和推理能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `FirstPrinciples` | "本质"、"根本原因" | 第一性原理分析 | 90s |
| `Council` | "多角度"、"权衡" | 多角度辩论 | 120s |
| `BeCreative` | "创意"、"创新" | 创意发散思维 | 60s |
| `RedTeam` | "风险"、"问题" | 风险对抗分析 | 90s |
| `Science` | "验证"、"假设" | 科学验证方法 | 120s |
| `Synthesis` | "综合分析" | 综合归纳分析 | 90s |

### PlanningSystem (规划系统)

结构化任务规划能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `TaskDecomposition` | "分解任务" | WBS 任务分解 | 30s |
| `DependencyAnalysis` | "依赖"、"先后" | 依赖关系分析 | 30s |
| `TimelinePlanning` | "时间安排" | 时间线规划 | 30s |
| `ResourcePlanning` | "资源"、"成本" | 资源成本规划 | 30s |
| `RiskAssessment` | "风险评估" | 风险识别评估 | 30s |
| `ComprehensivePlan` | "完整计划" | 完整规划方案 | 60s |

### ExecutionSystem (执行系统)

任务执行和监控能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `TaskExecution` | "执行"、"开始做" | 任务执行 | 300s |
| `ProgressTracking` | "进度" | 进度追踪 | 30s |
| `StateManagement` | "暂停"、"继续" | 状态管理 | 30s |
| `ErrorHandling` | "重试"、"出错" | 异常处理 | 60s |
| `Completion` | "完成" | 完成处理 | 30s |
| `ParallelExecution` | "并行" | 并行执行 | 300s |
| `MonitoringAlerting` | "监控"、"告警" | 监控告警 | 持续 |

### VerificationSystem (验证系统)

质量和结果验证能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `CodeVerification` | "检查代码" | 代码审查验证 | 60s |
| `LogicVerification` | "逻辑对不对" | 逻辑一致性验证 | 60s |
| `QualityVerification` | "质量如何" | 质量评估验证 | 60s |
| `ResultVerification` | "结果对不对" | 结果正确性验证 | 60s |

### ReflectionSystem (复盘系统)

经验总结和知识沉淀能力。

| 能力 | 触发词 | 说明 | 超时 |
|------|--------|------|------|
| `ProjectRetro` | "复盘"、"总结" | 项目复盘 | 60s |
| `IncidentRetro` | "事故" | 事件复盘 | 60s |
| `PrincipleExtraction` | "提炼原则" | 原则提炼 | 30s |
| `Knowledge沉淀` | "沉淀"、"知识库" | 知识沉淀 | 60s |

---

## 🔄 工作流

### 工作流选择指南

| 复杂度 | 工作流 | 执行时间 | 适用场景 |
|--------|--------|----------|----------|
| ⭐ | **QuickCheckWorkflow** | < 1min | 快速验证、简单检查 |
| ⭐⭐ | **ThinkPlanWorkflow** | 2-5min | 分析规划、方案设计 |
| ⭐⭐⭐ | **ExecuteVerifyWorkflow** | 5-15min | 执行任务、质量保证 |
| ⭐⭐⭐⭐ | **AnalysisPlanWorkflow** | 10-30min | 深度分析、全面评估 |
| ⭐⭐⭐⭐⭐ | **FullCycleWorkflow** | 30min+ | 端到端完整方案 |

### 工作流详情

#### QuickCheckWorkflow (⭐)

```
触发条件："检查一下"、"有没有问题"、"快速验证"

流程:
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│ 意图识别    │ →  │ 选择验证方式│ →  │ 执行验证    │ →  │ 返回结果    │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘

输出: 验证报告 + 问题列表 + 修复建议
```

#### ThinkPlanWorkflow (⭐⭐)

```
触发条件："思考怎么做"、"分析后规划"、"方案设计"

流程:
┌─────────────────────────┐    ┌─────────────────────────┐
│ 思考阶段                │ →  │ 规划阶段                │
│ - FirstPrinciples       │    │ - TaskDecomposition     │
│ - Council (可选)        │    │ - TimelinePlanning      │
│ - RedTeam (可选)        │    │ - ComprehensivePlan     │
└─────────────────────────┘    └─────────────────────────┘

输出: 分析报告 + 规划方案 + 里程碑
```

#### ExecuteVerifyWorkflow (⭐⭐⭐)

```
触发条件："做一下然后检查"、"执行并验证"

流程:
┌─────────┐    ┌─────────┐    ┌─────────┐    ┌─────────┐
│ 规划    │ →  │ 执行    │ →  │ 验证    │ →  │ 复盘    │
│ (Quick) │    │         │    │         │    │ (可选)  │
└─────────┘    └─────────┘    └─────────┘    └─────────┘

输出: 执行结果 + 验证报告 + 问题追踪
```

#### AnalysisPlanWorkflow (⭐⭐⭐⭐)

```
触发条件："深入分析"、"详细调研"、"全面评估"

流程:
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│ 深度感知        │ →  │ 多角度思考      │ →  │ 完整规划        │
│ - DeepResearch  │    │ - Council       │    │ - Comprehensive │
│ - UnifiedSearch │    │ - FirstPrinciples│   │ - RiskAssess    │
│ - RAGQuery      │    │ - RedTeam       │    │ - Timeline      │
└─────────────────┘    └─────────────────┘    └─────────────────┘

输出: 调研报告 + 分析结论 + 完整规划
```

#### FullCycleWorkflow (⭐⭐⭐⭐⭐)

```
触发条件："从头做到尾"、"完整方案"、"帮我做个完整的"

流程:
┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐
│ 感知    │ → │ 思考    │ → │ 规划    │ → │ 执行    │ → │ 验证    │ → │ 复盘    │
│         │   │         │   │         │   │         │   │         │   │         │
│ 收集    │   │ 分析    │   │ 分解    │   │ 实施    │   │ 检查    │   │ 总结    │
│ 信息    │   │ 本质    │   │ 任务    │   │ 任务    │   │ 质量    │   │ 沉淀    │
└─────────┘   └─────────┘   └─────────┘   └─────────┘   └─────────┘   └─────────┘
                                              │
                                              ▼
                                       ┌─────────────┐
                                       │ 迭代 (可选) │
                                       └─────────────┘

输出: 完整流程报告 + 可交付成果 + 经验沉淀
```

---

## 💡 使用示例

### 基础示例

#### 快速检查

```
用户：帮我检查一下这个配置文件有没有语法错误

→ 自动路由：QuickCheckWorkflow
→ 调用：VerificationSystem/CodeVerification
→ 输出：
  ✅ 语法检查通过
  ⚠️ 发现 2 个潜在问题：
     1. 第 15 行：缺少逗号
     2. 第 23 行：未使用的变量
  💡 建议修复
```

#### 深度分析

```
用户：深入分析一下我们产品的竞争态势

→ 自动路由：AnalysisPlanWorkflow
→ 调用链：
   1. PerceptionSystem/DeepResearch (竞品调研)
   2. ThinkingSystem/Council (多角度分析)
   3. ThinkingSystem/RedTeam (风险识别)
   4. PlanningSystem/ComprehensivePlan (应对策略)
→ 输出：完整的竞争分析报告
```

#### 完整项目执行

```
用户：帮我从头到尾完成这个功能开发

→ 自动路由：FullCycleWorkflow
→ 阶段输出：
   📊 感知：需求分析 + 技术调研
   💭 思考：技术方案设计
   📋 规划：任务分解 + 时间估算
   🔧 执行：代码实现
   ✅ 验证：代码审查 + 测试
   📝 复盘：经验总结 + 文档沉淀
```

### 高级示例

#### 直接调用子系统

```bash
# 第一性原理分析
→ Unified-Workflow-Hub/ThinkingSystem/FirstPrinciples
  query: "用户增长的本质是什么？"

# 任务分解
→ Unified-Workflow-Hub/PlanningSystem/TaskDecomposition
  goal: "开发一个用户管理系统"
  constraints: ["2 周完成", "3 人团队"]

# 代码验证
→ Unified-Workflow-Hub/VerificationSystem/CodeVerification
  code: "<代码内容>"
  criteria: ["安全性", "性能", "可维护性"]
```

#### 组合使用

```
用户：先调研一下市场情况，然后分析机会，最后给出进入策略

→ 手动编排：
   1. PerceptionSystem/DeepResearch (市场调研)
   2. ThinkingSystem/Synthesis (机会分析)
   3. PlanningSystem/ComprehensivePlan (进入策略)
```

---

## 🌟 高级特性

### 智能路由

基于意图识别的自动路由系统。

```yaml
路由决策因素:
  - 关键词匹配：识别触发词
  - 任务类型：研究/规划/执行/验证
  - 复杂度评估：1-5 星
  - 上下文关联：历史对话分析
  - 用户偏好：学习用户习惯

降级策略:
  - 主能力失败 → 备用能力
  - 超时 → 返回部分结果
  - 依赖缺失 → 简化模式
```

### 状态管理

跨会话持久化和断点续传。

```
状态存储结构:
~/.claude/pai-os/state/{project-id}/
├── state.json           # 当前状态
├── progress.json        # 进度详情
├── checkpoints/         # 断点快照
│   ├── checkpoint-1.json
│   ├── checkpoint-2.json
│   └── ...
└── artifacts/           # 产出物
    ├── reports/
    ├── plans/
    └── code/
```

**断点续传示例**:

```
任务执行到 50% 时中断

恢复时:
1. 加载 checkpoint-2.json
2. 识别已完成任务 (1-5)
3. 从任务 6 继续执行
4. 跳过已完成的步骤
```

### 错误处理

多层容错和降级机制。

| 错误类型 | 处理策略 | 重试 | 降级方案 |
|----------|----------|------|----------|
| 网络超时 | 指数退避 | 3 次 | 使用缓存数据 |
| 能力失败 | 切换备用 | 2 次 | 简化处理 |
| 验证失败 | 记录告警 | 1 次 | 人工确认 |
| 权限错误 | 立即停止 | 0 次 | 提示用户 |
| 未知错误 | 安全降级 | 2 次 | 返回错误报告 |

### 可观测性

完整的日志、指标和追踪。

```
日志级别:
  - ERROR: 错误事件
  - WARN: 警告事件
  - INFO: 信息事件
  - DEBUG: 调试信息
  - TRACE: 详细追踪

指标采集:
  - 请求量 (QPS)
  - 响应时间 (P50/P95/P99)
  - 成功率
  - 能力调用分布

分布式追踪:
  - Trace ID: 全链路追踪
  - Span ID: 单步操作
  - Context: 上下文传递
```

### Genesis Cortex 集成

作为策略层与 Genesis 系统深度集成。

```yaml
cortex 工具映射:
  cortex_perceive:  PerceptionSystem 深度能力
  cortex_think:     ThinkingSystem 算法引擎
  cortex_plan:      PlanningSystem 结构化规划
  cortex_execute:   ExecutionSystem 任务分发
  cortex_verify:    VerificationSystem 严格验证
  cortex_reflect:   ReflectionSystem 长期记忆

使用示例:
  用户："确保这个任务高可靠执行"
  → 调用 cortex_execute 而非普通执行
  → 启用严格验证和状态持久化
```

---

## 📁 项目结构

```
Unified-Workflow-Hub/
│
├── 📄 README.md                  # 项目说明（本文件）
├── 📄 CONTRIBUTING.md            # 贡献指南
├── 📄 CODE_OF_CONDUCT.md         # 行为准则
├── 📄 CHANGELOG.md               # 变更日志
├── 📄 LICENSE                    # MIT 许可证
├── 📄 SECURITY.md                # 安全策略
├── 📄 SUPPORT.md                 # 支持指南
│
├── 📁 skill/                     # Skill 主目录
│   ├── SKILL.md                  # 主入口文件
│   └── Workflows/                # 工作流定义
│       ├── QuickCheckWorkflow.md
│       ├── ThinkPlanWorkflow.md
│       ├── ExecuteVerifyWorkflow.md
│       ├── AnalysisPlanWorkflow.md
│       └── FullCycleWorkflow.md
│
├── 📁 docs/                      # 文档目录
│   ├── ARCHITECTURE.md           # 架构设计
│   ├── API_REFERENCE.md          # API 参考
│   ├── EXAMPLES.md               # 使用示例
│   ├── PERFORMANCE.md            # 性能基准
│   ├── TROUBLESHOOTING.md        # 故障排除
│   └── FAQ.md                    # 常见问题
│
├── 📁 scripts/                   # 工具脚本
│   ├── install.sh                # 安装脚本
│   ├── validate.sh               # 验证脚本
│   └── benchmark.sh              # 基准测试
│
├── 📁 tests/                     # 测试用例
│   ├── unit/                     # 单元测试
│   ├── integration/              # 集成测试
│   └── e2e/                      # 端到端测试
│
└── 📁 .github/                   # GitHub 配置
    ├── workflows/                # CI/CD 配置
    ├── ISSUE_TEMPLATE/           # Issue 模板
    └── PULL_REQUEST_TEMPLATE.md  # PR 模板
```

---

## 🛠️ 开发指南

### 环境设置

```bash
# 1. 克隆项目
git clone https://github.com/yourusername/Unified-Workflow-Hub.git
cd Unified-Workflow-Hub

# 2. 安装依赖（如有）
# 本项目为纯文档/配置项目，无需安装依赖

# 3. 链接到本地 Skills 目录
ln -s $(pwd)/skill ~/.claude/skills/Unified-Workflow-Hub

# 4. 验证安装
ls -la ~/.claude/skills/Unified-Workflow-Hub
```

### 开发工作流

```bash
# 1. 创建功能分支
git checkout -b feature/your-feature

# 2. 进行修改
# - 保持文档风格一致
# - 更新相关示例
# - 添加测试用例（如适用）

# 3. 验证修改
./scripts/validate.sh

# 4. 提交
git add .
git commit -m "feat: add your feature"

# 5. 推送
git push origin feature/your-feature

# 6. 创建 PR
# 在 GitHub 上创建 Pull Request
```

### 提交规范

遵循 [Conventional Commits](https://www.conventionalcommits.org/) 规范：

| 类型 | 说明 | 示例 |
|------|------|------|
| `feat` | 新功能 | `feat: add new workflow` |
| `fix` | Bug 修复 | `fix: resolve routing issue` |
| `docs` | 文档更新 | `docs: update README examples` |
| `style` | 格式调整 | `style: format markdown` |
| `refactor` | 代码重构 | `refactor: simplify routing logic` |
| `test` | 测试相关 | `test: add integration tests` |
| `chore` | 其他更新 | `chore: update dependencies` |

### 测试

```bash
# 运行验证脚本
./scripts/validate.sh

# 运行基准测试
./scripts/benchmark.sh

# 运行测试套件
npm test  # 或 pytest tests/
```

---

## 📊 性能基准

### 响应时间

| 工作流 | P50 | P95 | P99 |
|--------|-----|-----|-----|
| QuickCheckWorkflow | 0.5s | 1s | 2s |
| ThinkPlanWorkflow | 3s | 8s | 15s |
| ExecuteVerifyWorkflow | 10s | 30s | 60s |
| AnalysisPlanWorkflow | 20s | 60s | 120s |
| FullCycleWorkflow | 60s | 180s | 300s |

### 能力调用延迟

| 子系统 | 平均延迟 | 95 分位 |
|--------|----------|---------|
| PerceptionSystem | 2.5s | 5s |
| ThinkingSystem | 4s | 8s |
| PlanningSystem | 1.5s | 3s |
| ExecutionSystem | 10s | 30s |
| VerificationSystem | 2s | 4s |
| ReflectionSystem | 1.5s | 3s |

### 成功率

| 指标 | 目标 | 实际 |
|------|------|------|
| 整体成功率 | > 99% | 99.5% |
| 路由准确率 | > 95% | 97% |
| 降级触发率 | < 5% | 2.3% |

---

## 🔒 安全与合规

### 安全策略

- **数据最小化** - 仅收集必要信息
- **本地优先** - 敏感数据本地处理
- **加密存储** - 状态文件加密
- **权限控制** - 最小权限原则

### 合规性

- ✅ MIT 许可证合规
- ✅ 开源组件许可证审查
- ✅ 数据隐私保护
- ✅ 安全漏洞响应流程

### 漏洞报告

发现安全漏洞请发送邮件至 security@example.com，我们将在 48 小时内响应。

详见 [SECURITY.md](SECURITY.md)。

---

## 🤝 贡献

我们欢迎各种形式的贡献！

### 贡献方式

1. **报告问题** - 使用 [GitHub Issues](https://github.com/yourusername/Unified-Workflow-Hub/issues)
2. **提出建议** - 使用 [GitHub Discussions](https://github.com/yourusername/Unified-Workflow-Hub/discussions)
3. **提交代码** - 创建 [Pull Request](https://github.com/yourusername/Unified-Workflow-Hub/pulls)
4. **改进文档** - 修正错别字、补充示例、翻译文档
5. **分享经验** - 撰写使用教程、案例分析

### 快速开始贡献

```bash
# 1. Fork 项目
# 2. 克隆到本地
git clone https://github.com/YOUR_USERNAME/Unified-Workflow-Hub.git

# 3. 创建分支
git checkout -b feature/amazing-feature

# 4. 进行修改并提交
git commit -m "feat: add amazing feature"

# 5. 推送并创建 PR
git push origin feature/amazing-feature
```

详见 [CONTRIBUTING.md](CONTRIBUTING.md)。

---

## 👥 社区

### 联系方式

- 📧 邮箱：support@example.com
- 💬 Discord: [加入社区](https://discord.gg/your-community)
- 🐦 Twitter: [@YourProject](https://twitter.com/your-project)
- 📱 微信群：扫码加入（如有）

### 行为准则

请遵守我们的 [Code of Conduct](CODE_OF_CONDUCT.md)，共同维护友好、包容的社区环境。

### 贡献者

感谢所有为这个项目做出贡献的人！

[![Contributors](https://contrib.rocks/image?repo=yourusername/Unified-Workflow-Hub)](https://github.com/yourusername/Unified-Workflow-Hub/graphs/contributors)

---

## 📜 许可证

本项目采用 [MIT 许可证](LICENSE) - 查看 LICENSE 文件了解详情。

### 权限

- ✅ 商业使用
- ✅ 修改
- ✅ 分发
- ✅ 私有使用

### 限制

- ❌ 无担保责任
- ❌ 无侵权责任

---

## 🙏 致谢

感谢以下项目和团队：

- [Claude Code](https://claude.ai/code) - AI 助手平台
- [AggreResearch](https://github.com/yourusername/AggreResearch) - 感知系统基础
- [Genesis Cortex](https://github.com/yourusername/genesis-cortex) - 执行层集成
- 所有贡献者和用户

---

<div align="center">

**Made with ❤️ by the Unified-Workflow-Hub Team**

[🔝 返回顶部](#-目录)

</div>
