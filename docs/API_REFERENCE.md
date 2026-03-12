# API Reference

统一工作流中心能力调用 API 参考。

---

## 📋 目录

- [概述](#概述)
- [调用方式](#调用方式)
- [PerceptionSystem API](#perceptionsystem-api)
- [ThinkingSystem API](#thinkingsystem-api)
- [PlanningSystem API](#planningsystem-api)
- [ExecutionSystem API](#executionsystem-api)
- [VerificationSystem API](#verificationsystem-api)
- [ReflectionSystem API](#reflectionsysten-api)
- [错误码](#错误码)

---

## 概述

### 能力调用格式

```
→ Unified-Workflow-Hub/{Subsystem}/{Capability}
  参数:
    - param1: value1
    - param2: value2
```

### 响应格式

```json
{
  "status": "success|error",
  "data": { ... },
  "metadata": {
    "capability": "CapabilityName",
    "execution_time": "10s",
    "timestamp": "2025-02-15T10:30:00Z"
  }
}
```

---

## 调用方式

### 方式 1：直接调用

```
→ Unified-Workflow-Hub/ThinkingSystem/FirstPrinciples
  query: "用户增长的本质是什么？"
```

### 方式 2：工作流调用

```
→ Unified-Workflow-Hub/Workflows/FullCycleWorkflow
  goal: "开发一个用户管理系统"
```

### 方式 3：自动路由

```
→ Unified-Workflow-Hub
  用户输入：帮我深入分析一下市场情况
  (自动路由到 AnalysisPlanWorkflow)
```

---

## PerceptionSystem API

### QuickSearch

快速事实查询。

**调用**:
```
→ PerceptionSystem/QuickSearch
  query: string (required)
  limit: number (optional, default: 10)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "query": "AI 行业趋势",
    "results": [
      {
        "title": "2025 AI 发展趋势",
        "source": "example.com",
        "summary": "...",
        "url": "..."
      }
    ],
    "total": 10
  }
}
```

### DeepResearch

深度系统性研究。

**调用**:
```
→ PerceptionSystem/DeepResearch
  topic: string (required)
  depth: "standard" | "comprehensive" (optional)
  include_sources: boolean (optional, default: true)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "topic": "量子计算",
    "report": "...",
    "sources": [...],
    "confidence": 0.95
  }
}
```

### RAGQuery

知识检索。

**调用**:
```
→ PerceptionSystem/RAGQuery
  query: string (required)
  collection: string (optional)
  top_k: number (optional, default: 5)
```

---

## ThinkingSystem API

### FirstPrinciples

第一性原理分析。

**调用**:
```
→ ThinkingSystem/FirstPrinciples
  question: string (required)
  depth: number (optional, 1-5, default: 3)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "question": "用户增长的本质",
    "analysis": "...",
    "first_principles": [...],
    "conclusions": [...]
  }
}
```

### Council

多角度辩论。

**调用**:
```
→ ThinkingSystem/Council
  topic: string (required)
  perspectives: string[] (optional)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "topic": "是否进入新市场",
    "perspectives": {
      "市场": "...",
      "技术": "...",
      "财务": "...",
      "风险": "..."
    },
    "consensus": "...",
    "disagreements": [...]
  }
}
```

### RedTeam

风险对抗分析。

**调用**:
```
→ ThinkingSystem/RedTeam
  plan: string (required)
  scope: "security" | "business" | "technical" | "all"
```

---

## PlanningSystem API

### TaskDecomposition

任务分解。

**调用**:
```
→ PlanningSystem/TaskDecomposition
  goal: string (required)
  constraints: string[] (optional)
  max_depth: number (optional, default: 3)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "goal": "开发用户管理系统",
    "wbs": {
      "task": "开发用户管理系统",
      "subtasks": [
        {
          "task": "数据库设计",
          "subtasks": [...]
        }
      ]
    },
    "estimated_effort": "2 weeks"
  }
}
```

### ComprehensivePlan

完整规划。

**调用**:
```
→ PlanningSystem/ComprehensivePlan
  objective: string (required)
  include: string[] (optional)
    - "tasks"
    - "timeline"
    - "resources"
    - "risks"
```

---

## ExecutionSystem API

### TaskExecution

任务执行。

**调用**:
```
→ ExecutionSystem/TaskExecution
  plan: object (required)
  mode: "standard" | "fast" | "careful" (optional)
  parallel: boolean (optional, default: false)
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "executed_tasks": [...],
    "results": [...],
    "artifacts": [...]
  }
}
```

### ProgressTracking

进度追踪。

**调用**:
```
→ ExecutionSystem/ProgressTracking
  project_id: string (required)
```

---

## VerificationSystem API

### CodeVerification

代码验证。

**调用**:
```
→ VerificationSystem/CodeVerification
  code: string (required)
  language: string (optional)
  criteria: string[] (optional)
    - "syntax"
    - "security"
    - "performance"
    - "maintainability"
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "verdict": "PASS|WARN|FAIL",
    "issues": [
      {
        "severity": "high|medium|low",
        "location": "line 15",
        "description": "...",
        "suggestion": "..."
      }
    ],
    "score": {
      "overall": 85,
      "syntax": 100,
      "security": 90,
      "performance": 80
    }
  }
}
```

### ResultVerification

结果验证。

**调用**:
```
→ VerificationSystem/ResultVerification
  expected: any (required)
  actual: any (required)
  tolerance: number (optional)
```

---

## ReflectionSystem API

### ProjectRetro

项目复盘。

**调用**:
```
→ ReflectionSystem/ProjectRetro
  project_id: string (required)
  participants: string[] (optional)
  focus: string[] (optional)
    - "successes"
    - "failures"
    - "learnings"
```

**响应**:
```json
{
  "status": "success",
  "data": {
    "summary": "...",
    "successes": [...],
    "failures": [...],
    "learnings": [...],
    "action_items": [...]
  }
}
```

### PrincipleExtraction

原则提炼。

**调用**:
```
→ ReflectionSystem/PrincipleExtraction
  experience: string (required)
  domain: string (optional)
```

---

## 错误码

### 通用错误

| 错误码 | 说明 | 解决方案 |
|--------|------|----------|
| `UWH-001` | 参数缺失 | 检查必填参数 |
| `UWH-002` | 参数类型错误 | 检查参数类型 |
| `UWH-003` | 能力不存在 | 检查能力名称 |
| `UWH-004` | 超时 | 增加超时时间或重试 |

### 子系统错误

| 错误码 | 子系统 | 说明 |
|--------|--------|------|
| `PER-001` | Perception | 搜索失败 |
| `PER-002` | Perception | 数据源不可用 |
| `THK-001` | Thinking | 分析失败 |
| `PLN-001` | Planning | 规划失败 |
| `EXE-001` | Execution | 执行失败 |
| `VER-001` | Verification | 验证失败 |
| `REF-001` | Reflection | 复盘失败 |

### 错误响应格式

```json
{
  "status": "error",
  "error": {
    "code": "UWH-001",
    "message": "缺少必填参数：query",
    "details": {
      "missing_param": "query"
    },
    "suggestion": "请提供 query 参数"
  }
}
```

---

## 限流说明

| 能力类型 | 限流 | 说明 |
|----------|------|------|
| QuickSearch | 60/min | 快速查询 |
| DeepResearch | 10/min | 深度研究 |
| Thinking/* | 30/min | 思考能力 |
| Planning/* | 30/min | 规划能力 |
| Execution/* | 10/min | 执行能力 |
| Verification/* | 30/min | 验证能力 |
| Reflection/* | 30/min | 复盘能力 |

---

<div align="center">

**API Reference - 完整的能力调用文档**

</div>
