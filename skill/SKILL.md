---
name: Unified-Workflow-Hub
description: 统一工作流中心 - 整合感知、思考、规划、执行、验证、复盘六大子系统。USE WHEN 用户需要完整AI工作流，或需要智能路由到合适子系统时。
---

# Unified-Workflow-Hub

统一工作流中心 - 整合六大子系统的统一AI能力平台。

## 核心价值

- **统一入口**：一个Skill解决所有AI能力需求
- **智能路由**：自动分析意图，路由到最合适的子系统
- **完整工作流**：支持从思考到复盘的完整闭环
- **灵活组合**：各子系统可独立使用，也可组合使用
- **容错降级**：完善的错误处理和降级机制

## 系统架构

```
                         ┌──────────────────────────────────────────┐
                         │                   Unified-Workflow-Hub                  │
                         │            (统一入口 + 智能路由)          │
                         └────────────────────┬───────────────────┘
                                                │
        ┌─────────────┬─────────────┬────────────┼─────────────┬─────────────┐
        │             │             │            │             │             │
        ▼             ▼             ▼            ▼             ▼             ▼
   ┌─────────┐   ┌─────────┐   ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐
   │Percep- │   │Thinking │   │Planning  │ │Execution │ │Verifi-   │ │Reflection│
   │tion    │◄─►│System   │◄─►│System    │ │System    │ │cation    │ │System    │
   └─────────┘   └─────────┘   └──────────┘ └──────────┘ └──────────┘ └──────────┘
        │             │             │            │             │             │
        └─────────────┴─────────────┴────────────┴─────────────┴─────────────┘
                                                │
                                       ┌────────▼────────┐
                                       │   State Manager  │
                                       │   状态管理       │
                                       └─────────────────┘
```

---

## 统一能力矩阵（可直接调用）

### PerceptionSystem 能力 (AggreResearch)

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `PerceptionSystem/QuickSearch` | "搜索"、"查一下" | 快速事实查询 | ✅ |
| `PerceptionSystem/Research` | "调研"、"研究" | 标准研究分析 | ✅ |
| `PerceptionSystem/DeepResearch` | "深度调研" | 深度系统性研究 | ✅ |
| `PerceptionSystem/DeepReport` | "深度报告" | Manus级深度报告 | ✅ |
| `PerceptionSystem/RAGIndex` | "建索引" | 知识索引 | ✅ |
| `PerceptionSystem/RAGQuery` | "查询笔记" | 知识检索 | ✅ |
| `PerceptionSystem/UnifiedSearch` | "搜索我" | 跨数据源搜索 | ✅ |
| `PerceptionSystem/DataSync` | "同步" | 个人数据同步 | ✅ |
| `PerceptionSystem/BrowserScrape` | "抓取" | 浏览器抓取 | ✅ |
| `PerceptionSystem/OSINTInvestigation` | "调查" | OSINT调查 | ✅ |
| `PerceptionSystem/MultimediaIndex` | "多媒体索引" | 音视频索引 | ✅ |
| `PerceptionSystem/MultimodalRetrieval` | "多模态检索" | 图文音视频检索 | ✅ |

### ThinkingSystem 能力

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `ThinkingSystem/FirstPrinciples` | "本质"、"根本原因" | 第一性原理 | ✅ |
| `ThinkingSystem/Council` | "多角度"、"权衡" | 多角度辩论 | ✅ |
| `ThinkingSystem/BeCreative` | "创意"、"创新" | 创意发散 | ✅ |
| `ThinkingSystem/RedTeam` | "风险"、"问题" | 风险分析 | ✅ |
| `ThinkingSystem/Science` | "验证"、"假设" | 科学验证 | ✅ |
| `ThinkingSystem/Synthesis` | "综合分析" | 综合分析 | ✅ |

### PlanningSystem 能力

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `PlanningSystem/TaskDecomposition` | "分解任务" | 任务分解 | ✅ |
| `PlanningSystem/DependencyAnalysis` | "依赖"、"先后" | 依赖分析 | ✅ |
| `PlanningSystem/TimelinePlanning` | "时间安排" | 时间规划 | ✅ |
| `PlanningSystem/ResourcePlanning` | "资源"、"成本" | 资源规划 | ✅ |
| `PlanningSystem/RiskAssessment` | "风险评估" | 风险评估 | ✅ |
| `PlanningSystem/ComprehensivePlan` | "完整计划" | 完整计划 | ✅ |

### ExecutionSystem 能力

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `ExecutionSystem/TaskExecution` | "执行"、"开始做" | 任务执行 | ✅ |
| `ExecutionSystem/ProgressTracking` | "进度" | 进度追踪 | ✅ |
| `ExecutionSystem/StateManagement` | "暂停"、"继续" | 状态管理 | ✅ |
| `ExecutionSystem/ErrorHandling` | "重试"、"出错" | 异常处理 | ✅ |
| `ExecutionSystem/Completion` | "完成" | 完成处理 | ✅ |
| `ExecutionSystem/ParallelExecution` | "并行" | 并行执行 | ✅ |
| `ExecutionSystem/MonitoringAlerting` | "监控"、"告警" | 监控告警 | ✅ |

### VerificationSystem 能力

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `VerificationSystem/CodeVerification` | "检查代码" | 代码验证 | ✅ |
| `VerificationSystem/LogicVerification` | "逻辑对不对" | 逻辑验证 | ✅ |
| `VerificationSystem/QualityVerification` | "质量如何" | 质量验证 | ✅ |
| `VerificationSystem/ResultVerification` | "结果对不对" | 结果验证 | ✅ |

### ReflectionSystem 能力

| 能力 | 触发词 | 说明 | 状态 |
|------|--------|------|------|
| `ReflectionSystem/ProjectRetro` | "复盘"、"总结" | 项目复盘 | ✅ |
| `ReflectionSystem/IncidentRetro` | "事故" | 事件复盘 | ✅ |
| `ReflectionSystem/PrincipleExtraction` | "提炼原则" | 原则提炼 | ✅ |
| `ReflectionSystem/Knowledge沉淀` | "沉淀"、"知识库" | 知识沉淀 | ✅ |

---

## 核心工作流（5套）

### 工作流选择指南

| 场景复杂度 | 适合工作流 | 说明 |
|------------|------------|------|
| ⭐ | **QuickCheckWorkflow** | 快速验证/检查 |
| ⭐⭐ | **ThinkPlanWorkflow** | 思考+规划 |
| ⭐⭐⭐ | **ExecuteVerifyWorkflow** | 执行+验证 |
| ⭐⭐⭐⭐ | **AnalysisPlanWorkflow** | 深度分析+规划 |
| ⭐⭐⭐⭐⭐ | **FullCycleWorkflow** | 完整流程 |

### 工作流详情

#### 1. QuickCheckWorkflow - 快速检查
```
触发: "检查一下"、"有没有问题"、"快速验证"
流程: 意图识别 → 选择验证方式 → 执行验证 → 返回结果
复杂度: ⭐
```

#### 2. ThinkPlanWorkflow - 思考规划
```
触发: "思考怎么做"、"分析后规划"
流程: 思考(FirstPrinciples/Council/RedTeam) → 规划(ComprehensivePlan)
复杂度: ⭐⭐
```

#### 3. ExecuteVerifyWorkflow - 执行验证
```
触发: "做一下然后检查"、"执行并验证"
流程: 规划(Quick) → 执行 → 验证 → 复盘(可选)
复杂度: ⭐⭐⭐
```

#### 4. AnalysisPlanWorkflow - 分析规划
```
触发: "深入分析"、"详细调研"、"全面评估"
流程: 深度感知 → 多角度思考 → 完整规划
复杂度: ⭐⭐⭐⭐
```

#### 5. FullCycleWorkflow - 完整流程
```
触发: "从头做到尾"、"完整方案"
流程: 感知 → 思考 → 规划 → 执行 → 验证 → 复盘 → 迭代(可选)
复杂度: ⭐⭐⭐⭐⭐
```

---

## 智能路由规则

### 路由决策流程

```
用户输入
    │
    ▼
┌─────────────────────────────────────────────┐
│  1. 意图分析                                 │
│     - 提取关键词                            │
│     - 识别任务类型                          │
│     - 评估复杂度(1-5星)                    │
└─────────────────────┬───────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────┐
│  2. 工作流匹配                               │
│     - 精确匹配优先                           │
│     - 模糊匹配次之                           │
│     - 默认FullCycleWorkflow                 │
└─────────────────────┬───────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────┐
│  3. 能力路由                                 │
│     - 选择子系统能力                         │
│     - 确定并行/串行                          │
│     - 设置超时时间                           │
└─────────────────────┬───────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────┐
│  4. 执行与降级                               │
│     - 执行主路径                             │
│     - 失败则降级                             │
│     - 超时则重试                             │
└─────────────────────────────────────────────┘
```

### 触发词 → 工作流映射

| 触发词 | 工作流 | 优先级 |
|--------|--------|--------|
| "完整"、"从头到尾" | FullCycleWorkflow | 1 |
| "深入分析"、"详细调研" | AnalysisPlanWorkflow | 1 |
| "规划并执行"、"怎么做" | ExecuteVerifyWorkflow | 1 |
| "思考怎么做" | ThinkPlanWorkflow | 1 |
| "检查"、"有没有问题" | QuickCheckWorkflow | 1 |
| "敏捷"、"迭代" | FullCycleWorkflow(迭代模式) | 1 |
| "赶紧开始"、"马上做" | ExecuteVerifyWorkflow(快速) | 1 |

---

## 状态管理

### 会话内状态

```
ExecutionSystem/StateManagement 负责管理：
├── 当前任务状态 (pending/running/completed/failed)
├── 执行进度 (X/Y 任务)
├── 中间结果 (临时数据)
└── 断点信息 (失败时的恢复点)
```

### 跨会话持久化

```
状态存储位置: ~/.claude/pai-os/state/
├── projects/
│   └── {project-id}/
│       ├── state.json      # 项目状态
│       ├── progress.json    # 进度详情
│       └── checkpoints/    # 断点列表
└── sessions/
    └── {session-id}/       # 会话状态
```

### 断点续传

```
恢复流程:
1. 加载最近状态
2. 识别最后成功的步骤
3. 从断点继续执行
4. 跳过已完成任务
```

---

## 错误处理

### 错误类型与策略

| 错误类型 | 处理策略 | 重试次数 |
|----------|----------|----------|
| 网络超时 | 等待+重试 | 3次 |
| 子系统失败 | 降级到备用能力 | 2次 |
| 验证失败 | 记录并继续/回滚 | 1次 |
| 权限错误 | 提示用户 | 0次 |
| 未知错误 | 记录+降级 | 2次 |

### 降级机制

```
子系统A失败
    │
    ▼
┌──────────────────┐
│ 检查是否有备用能力│
└────────┬─────────┘
         │
    ┌────┴────┐
    │ 有备用  │ 无备用
    ▼         ▼
使用备用   返回错误
    │     +  建议
    ▼
继续执行
```

### 超时配置

| 子系统 | 超时 | 说明 |
|--------|------|------|
| PerceptionSystem | 60s | 搜索/调研类 |
| ThinkingSystem | 120s | 深度思考类 |
| PlanningSystem | 30s | 规划类 |
| ExecutionSystem | 300s | 执行类(可配置) |
| VerificationSystem | 60s | 验证类 |
| ReflectionSystem | 30s | 复盘类 |

---

## 与PAI Algorithm深度集成

### ISC传递机制

```
PAI Algorithm                    Unified-Workflow-Hub
    │
    ├── ISC: "代码无语法错误"
    │        │
    │        ▼
    │   VerificationSystem/CodeVerification
    │        │
    │        ▼
    │   返回: 验证结果 + 证据
    │
    ├── ISC: "生成完整计划"
    │        │
    │        ▼
    │   FullCycleWorkflow
    │        │
    │        ▼
    │   返回: 完整计划 + 里程碑
    │
    └── ISC: "确保项目按时完成"
             │
             ▼
         ExecutionSystem + ProgressTracking
             │
             ▼
         返回: 进度状态 + 预测
```

### Phase映射增强

```
PAI Algorithm      Unified-Workflow-Hub能力              ISC处理
────────────────────────────────────────────────────────
OBSERVE          PerceptionSystem        收集→验证
                  │
THINK    ──────►  ThinkingSystem    ─────► 分析→ISC更新
                  │
PLAN     ──────►  PlanningSystem   ─────► 计划→ISC对齐
                  │
EXECUTE  ──────►  ExecutionSystem  ─────► 执行→状态更新
                  │
VERIFY   ──────►  VerificationSystem ────► 验证→ISC比对
                  │
LEARN    ──────►  ReflectionSystem  ─────► 复盘→原则沉淀
```

---

## 使用示例

### 直接调用子系统能力

```
用户：帮我用第一性原理分析这个问题
→ Unified-Workflow-Hub → ThinkingSystem/FirstPrinciples
→ 返回: 本质分析

用户：查一下最新的AI新闻
→ Unified-Workflow-Hub → PerceptionSystem/QuickSearch
→ 返回: 新闻列表

用户：检查这段代码有没有bug
→ Unified-Workflow-Hub → VerificationSystem/CodeVerification
→ 返回: 检查报告
```

### 使用工作流

```
用户：帮我从头做到尾
→ Unified-Workflow-Hub → FullCycleWorkflow
→ 感知 → 思考 → 规划 → 执行 → 验证 → 复盘
→ 返回: 完整报告

用户：快速检查一下
→ Unified-Workflow-Hub → QuickCheckWorkflow
→ 返回: 验证结果

用户：帮我分析并规划
→ Unified-Workflow-Hub → AnalysisPlanWorkflow
→ 返回: 分析报告 + 规划方案
```

---

## 详细文档

- [Workflows/QuickCheckWorkflow.md](Workflows/QuickCheckWorkflow.md) - 快速检查
- [Workflows/ThinkPlanWorkflow.md](Workflows/ThinkPlanWorkflow.md) - 思考规划
- [Workflows/ExecuteVerifyWorkflow.md](Workflows/ExecuteVerifyWorkflow.md) - 执行验证
- [Workflows/AnalysisPlanWorkflow.md](Workflows/AnalysisPlanWorkflow.md) - 分析规划
- [Workflows/FullCycleWorkflow.md](Workflows/FullCycleWorkflow.md) - 完整流程

## 相关子系统

- [SkillRouter](../SkillRouter/) - 路由入口
- [PerceptionSystem](../PerceptionSystem/) - 感知系统(AggreResearch)
- [ThinkingSystem](../ThinkingSystem/) - 思考系统
- [PlanningSystem](../PlanningSystem/) - 规划系统
- [ExecutionSystem](../ExecutionSystem/) - 执行系统
- [VerificationSystem](../VerificationSystem/) - 验证系统

## Genesis Cortex Integration (Bi-Cameral Mind)

Unified-Workflow-Hub serves as the **Strategy Layer (Prefrontal Cortex)** for the Genesis system. It delegates rigorous execution to the **Mechanics Layer (Motor Cortex)** via the Genesis Cortex Bridge.

### Bridge Capabilities

The following tools are exposed by the Genesis Cortex Bridge (`genesis-cortex-bridge`) and should be used when rigorous execution, state management, or complex reasoning is required.

| Subsystem | Cortex Tool | Description |
|-----------|-------------|-------------|
| **Perception** | `cortex_perceive` | Execute deep research using the Toolkit's search engines. |
| **Thinking** | `cortex_think` | Apply rigorous algorithms (AlgorithmEngine) or cognitive patterns (Fabric). |
| **Planning** | `cortex_plan` | Generate structured plans with resource and constraint analysis. |
| **Execution** | `cortex_execute` | Dispatch tasks to sub-agents via TeamManager. |
| **Verification** | `cortex_verify` | Verify artifacts against specific criteria. |
| **Reflection** | `cortex_reflect` | Update long-term memory and extract lessons (Telos). |

### Usage Instructions

When the user intent requires high-reliability execution or state persistence:
1.  **Identify** the appropriate subsystem.
2.  **Call** the corresponding `cortex_*` tool instead of generating text.
3.  **Pass** the structured arguments (query, context, goal, etc.).

Example:
> User: "Research the latest quantum computing advances and plan a blog post."
> Action:
> 1. Call `cortex_perceive(query="quantum computing advances", depth="deep")`
> 2. Call `cortex_plan(goal="Write blog post", context=perceive_result)`
