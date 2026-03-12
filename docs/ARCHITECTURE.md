# Architecture Documentation

## 📋 Table of Contents

- [Overview](#overview)
- [Design Principles](#design-principles)
- [System Architecture](#system-architecture)
- [Component Details](#component-details)
- [Data Flow](#data-flow)
- [Integration Patterns](#integration-patterns)
- [Deployment Architecture](#deployment-architecture)
- [Scalability](#scalability)
- [Security Architecture](#security-architecture)
- [Future Architecture](#future-architecture)

---

## Overview

Unified-Workflow-Hub is designed as a layered architecture that separates concerns across four main layers:

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer                        │
│              (User Interface / API Gateway)                  │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    Orchestration Layer                       │
│         (Routing / Workflow Engine / State Management)       │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    Capability Layer                          │
│    (Perception / Thinking / Planning / Execution /          │
│     Verification / Reflection)                               │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    Infrastructure Layer                      │
│         (Storage / Logging / Monitoring / Security)          │
└─────────────────────────────────────────────────────────────┘
```

---

## Design Principles

### 1. Separation of Concerns

Each layer has a single responsibility:

| Layer | Responsibility |
|-------|---------------|
| Presentation | User interaction, input/output |
| Orchestration | Routing, workflow coordination |
| Capability | Specific AI capabilities |
| Infrastructure | Cross-cutting concerns |

### 2. Loose Coupling

Components communicate through well-defined interfaces:

```
┌──────────────┐     ┌──────────────┐
│  Component A │────►│  Component B │
└──────────────┘     └──────────────┘
     Interface: Contract-based communication
```

### 3. High Cohesion

Related functionality is grouped together:

```
ThinkingSystem
├── FirstPrinciples
├── Council
├── BeCreative
├── RedTeam
├── Science
└── Synthesis
```

### 4. Fail-Fast with Graceful Degradation

```
Request
    │
    ▼
┌─────────────┐
│ Validate    │ ──► Fail fast if invalid
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ Execute     │ ──► Degrade gracefully on error
└──────┬──────┘
       │
       ▼
    Response
```

### 5. Observability by Design

Every component emits logs, metrics, and traces:

```
Component
├── Logs (What happened)
├── Metrics (How much/many)
└── Traces (Where it went)
```

---

## System Architecture

### Core Components

```
┌─────────────────────────────────────────────────────────────────┐
│                      Unified-Workflow-Hub                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                   Entry Point (SKILL.md)                  │  │
│  └─────────────────────┬────────────────────────────────────┘  │
│                        │                                        │
│  ┌─────────────────────▼────────────────────────────────────┐  │
│  │                   Intent Engine                           │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │  Keyword    │  │  Context    │  │  Complexity │       │  │
│  │  │  Extractor  │  │  Analyzer   │  │  Evaluator  │       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  └─────────────────────┬────────────────────────────────────┘  │
│                        │                                        │
│  ┌─────────────────────▼────────────────────────────────────┐  │
│  │                   Router                                  │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │  Workflow   │  │  Capability │  │  Fallback   │       │  │
│  │  │  Selector   │  │  Matcher    │  │  Handler    │       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  └─────────────────────┬────────────────────────────────────┘  │
│                        │                                        │
│  ┌─────────────────────▼────────────────────────────────────┐  │
│  │                   Executor                                │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │  Task       │  │  Timeout    │  │  Retry      │       │  │
│  │  │  Dispatcher │  │  Controller │  │  Manager    │       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### Subsystem Architecture

Each subsystem follows a consistent pattern:

```
┌────────────────────────────────────────────┐
│            Subsystem (e.g., Thinking)      │
├────────────────────────────────────────────┤
│                                            │
│  ┌──────────────────────────────────────┐ │
│  │           Capability Interface        │ │
│  └──────────────────┬───────────────────┘ │
│                     │                     │
│  ┌──────────────────▼───────────────────┐ │
│  │           Core Logic                  │ │
│  │  ┌────────┐  ┌────────┐  ┌────────┐  │ │
│  │  │ Algo 1 │  │ Algo 2 │  │ Algo 3 │  │ │
│  │  └────────┘  └────────┘  └────────┘  │ │
│  └──────────────────┬───────────────────┘ │
│                     │                     │
│  ┌──────────────────▼───────────────────┐ │
│  │           Output Formatter            │ │
│  └───────────────────────────────────────┘ │
│                                            │
└────────────────────────────────────────────┘
```

---

## Component Details

### Intent Engine

**Purpose**: Analyze user input to determine intent and complexity.

**Components**:

| Component | Function | Algorithm |
|-----------|----------|-----------|
| Keyword Extractor | Extract trigger words | Pattern matching + NLP |
| Context Analyzer | Understand conversation context | Window-based context |
| Complexity Evaluator | Assess task complexity | Rule-based scoring |

**Input/Output**:

```
Input: "帮我深入分析一下市场情况"

Output:
{
  "intent": "analysis",
  "keywords": ["深入分析", "市场"],
  "complexity": 4,
  "suggested_workflow": "AnalysisPlanWorkflow"
}
```

### Router

**Purpose**: Route requests to appropriate workflows or capabilities.

**Routing Strategy**:

```
1. Exact Match (highest priority)
   └── Trigger word matches workflow exactly

2. Pattern Match
   └── Fuzzy match on keywords

3. Semantic Match
   └── AI-based intent understanding

4. Default
   └── FullCycleWorkflow
```

### State Manager

**Purpose**: Manage state across sessions and enable checkpoint resume.

**State Structure**:

```json
{
  "project_id": "uuid",
  "session_id": "uuid",
  "status": "running",
  "current_workflow": "FullCycleWorkflow",
  "current_phase": "execution",
  "progress": {
    "completed": 15,
    "total": 20,
    "percentage": 75
  },
  "checkpoints": [
    {
      "id": "checkpoint-1",
      "phase": "planning",
      "timestamp": "2025-02-15T10:30:00Z",
      "state": {...}
    }
  ],
  "artifacts": {
    "reports": [...],
    "plans": [...],
    "code": [...]
  }
}
```

---

## Data Flow

### Request Flow

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  User    │────►│  Entry   │────►│  Intent  │────►│  Router  │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
                                                      │
                                                      ▼
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  Output  │◄────│  Aggregate│◄────│  Execute │◄────│ Workflow │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
```

### State Persistence Flow

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  Change  │────►│  Validate│────►│  Serialize│───►│  Write   │
│  Event   │     │  State   │     │  State    │     │  to Disk │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
```

### Error Propagation Flow

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  Error   │────►│  Catch   │────►│  Handle  │────►│  Recover │
│  Occurs  │     │  Error   │     │  (Retry/ │     │  or      │
│          │     │          │     │  Fallback)│    │  Report  │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
```

---

## Integration Patterns

### Synchronous Integration

```
Caller                    Callee
  │                        │
  │─────── Request ───────►│
  │                        │
  │◄────── Response ───────│
  │                        │
```

**Use Case**: Simple capability calls

### Asynchronous Integration

```
Caller                    Callee
  │                        │
  │─────── Task ──────────►│
  │                        │
  │◄────── Acknowledge ────│
  │                        │
  │◄────── Callback ───────│
  │                        │
```

**Use Case**: Long-running tasks

### Event-Driven Integration

```
┌──────────┐     ┌──────────┐     ┌──────────┐
│  Event   │────►│  Event   │────►│  Event   │
│  Source  │     │  Bus     │     │  Handler │
└──────────┘     └──────────┘     └──────────┘
```

**Use Case**: Decoupled subsystem communication

---

## Deployment Architecture

### Local Deployment (Claude Code Skills)

```
┌─────────────────────────────────────────┐
│           Claude Code Environment        │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │    Unified-Workflow-Hub Skill    │ │
│  │                                   │ │
│  │  ┌─────────┐  ┌─────────┐       │ │
│  │  │  skill/ │  │  docs/  │       │ │
│  │  └─────────┘  └─────────┘       │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │      State Storage (Local)        │ │
│  │   ~/.claude/pai-os/state/         │ │
│  └───────────────────────────────────┘ │
└─────────────────────────────────────────┘
```

### Enterprise Deployment (Future)

```
┌─────────────────────────────────────────────────────────┐
│                    Load Balancer                         │
└────────────────────┬────────────────────────────────────┘
                     │
        ┌────────────┼────────────┐
        │            │            │
        ▼            ▼            ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│   Instance   │ │   Instance   │ │   Instance   │
│      1       │ │      2       │ │      3       │
└──────┬───────┘ └──────┬───────┘ └──────┬───────┘
       │                │                │
       └────────────────┼────────────────┘
                        │
        ┌───────────────┼───────────────┐
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│   Redis      │ │  PostgreSQL  │ │     S3       │
│   (Cache)    │ │  (State)     │ │ (Artifacts)  │
└──────────────┘ └──────────────┘ └──────────────┘
```

---

## Scalability

### Horizontal Scaling Strategy

```
┌──────────────────────────────────────────────────────┐
│                  Auto-scaling Group                   │
│                                                       │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐ │
│  │ Pod 1   │  │ Pod 2   │  │ Pod 3   │  │ Pod N   │ │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘ │
│                                                       │
│  Scale Out: CPU > 70% or Queue > 100                 │
│  Scale In:  CPU < 30% and Queue < 10                 │
└──────────────────────────────────────────────────────┘
```

### Performance Optimization

| Optimization | Description | Impact |
|--------------|-------------|--------|
| Caching | Cache frequent queries | 50% latency reduction |
| Parallel Execution | Run independent tasks concurrently | 2-5x throughput |
| Lazy Loading | Load capabilities on demand | 30% memory reduction |
| Connection Pooling | Reuse connections | 40% connection overhead reduction |

---

## Security Architecture

### Defense in Depth

```
┌─────────────────────────────────────────────────────────┐
│                    Perimeter Security                    │
│              (Firewall, WAF, DDoS Protection)            │
└─────────────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────┐
│                    Application Security                  │
│           (Authentication, Authorization, Input Val)     │
└─────────────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────┐
│                    Data Security                         │
│           (Encryption, Masking, Access Control)          │
└─────────────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────────┐
│                    Infrastructure Security               │
│           (Network Segmentation, Hardening)              │
└─────────────────────────────────────────────────────────┘
```

### Data Flow Security

```
Input ──► Validate ──► Sanitize ──► Process ──► Encrypt ──► Store
              │            │                      │
              ▼            ▼                      ▼
         Log Invalid   Block XSS           Encrypt at Rest
         Requests      & SQLi              in Transit
```

---

## Future Architecture

### Planned Enhancements

#### 1. Distributed Workflow Engine

```
┌─────────────────────────────────────────────────────┐
│               Workflow Orchestrator                  │
│                                                      │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────┐ │
│  │  Workflow   │    │  Distributed │    │  State  │ │
│  │  Designer   │───►│  Executor    │───►│  Store  │ │
│  └─────────────┘    └─────────────┘    └─────────┘ │
└─────────────────────────────────────────────────────┘
```

#### 2. Machine Learning Enhancement

- Intent recognition improvement with ML
- Predictive routing based on historical data
- Anomaly detection for error prevention

#### 3. Plugin Architecture

```
┌─────────────────────────────────────────────────────┐
│                  Plugin Framework                   │
│                                                      │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌────────┐ │
│  │ Official│  │Community│  │Enterprise│  │Custom  │ │
│  │ Plugins │  │ Plugins │  │ Plugins  │  │Plugins │ │
│  └─────────┘  └─────────┘  └─────────┘  └────────┘ │
└─────────────────────────────────────────────────────┘
```

### Architecture Evolution

```
v1.0 (Current)          v2.0 (Planned)         v3.0 (Future)
─────────────────       ─────────────────      ─────────────────
Monolithic Skill   ──►  Microservices     ──►  Serverless
Local State        ──►  Distributed State ──►  Cloud Native
Manual Routing     ──►  ML-based Routing  ──►  Autonomous
Static Workflows   ──►  Dynamic Workflows ──►  Self-healing
```

---

## Decision Records

### Architecture Decision Record (ADR) Template

```markdown
# ADR-XXX: [Title]

## Status
[Proposed | Accepted | Deprecated | Superseded]

## Context
[What is the issue that we're seeing?]

## Decision
[What is the change that we're proposing?]

## Consequences
[What becomes easier or more difficult?]
```

### Current ADRs

| ADR | Title | Status |
|-----|-------|--------|
| ADR-001 | Use Markdown for documentation | Accepted |
| ADR-002 | Layered architecture pattern | Accepted |
| ADR-003 | Local-first state storage | Accepted |
| ADR-004 | MIT license | Accepted |

---

<div align="center">

**Architecture is about trade-offs. Choose wisely.** 🏗️

[🔝 Back to Top](#-table-of-contents)

</div>
