# Examples

统一工作流中心使用示例合集。

---

## 📋 目录

- [基础示例](#基础示例)
- [进阶示例](#进阶示例)
- [场景示例](#场景示例)
- [组合示例](#组合示例)
- [最佳实践](#最佳实践)

---

## 基础示例

### 1. 快速检查

#### 代码检查

```
用户：帮我检查一下这段代码有没有问题

```python
def calculate_average(numbers):
    total = sum(numbers)
    average = total / len(numbers)
    return average
```

→ 自动路由：QuickCheckWorkflow
→ 输出：验证报告 + 修复建议
```

#### 配置检查

```
用户：检查一下这个 JSON 配置有没有语法错误

```json
{
  "server": {
    "host": "localhost",
    "port": 8080
  }
}
```
```

---

### 2. 思考分析

#### 第一性原理分析

```
用户：用第一性原理分析一下，用户增长的本质是什么？

→ 调用：ThinkingSystem/FirstPrinciples
→ 输出：本质分析 + 核心驱动因素
```

#### 多角度分析

```
用户：从多个角度分析一下是否应该进入东南亚市场

→ 调用：ThinkingSystem/Council
→ 输出：市场/技术/财务/风险多视角分析
```

---

### 3. 任务规划

#### 任务分解

```
用户：帮我分解这个任务：开发一个用户管理系统

→ 调用：PlanningSystem/TaskDecomposition
→ 输出：WBS 树形结构
```

#### 完整规划

```
用户：帮我做一个完整的项目规划

目标：3 个月内上线电商平台
团队：5 人开发团队
预算：50 万

→ 调用：PlanningSystem/ComprehensivePlan
→ 输出：完整规划方案
```

---

### 4. 执行验证

#### 代码执行

```
用户：帮我写一个 Python 脚本，读取 CSV 文件并生成统计报告

→ 调用：ExecutionSystem/TaskExecution
→ 输出：可运行的脚本 + 使用说明
```

#### 质量验证

```
用户：检查一下这段代码的质量

→ 调用：VerificationSystem/QualityVerification
→ 输出：质量评分 + 改进建议
```

---

## 进阶示例

### 1. 深度调研

```
用户：深入调研一下生成式 AI 在企业服务领域的应用现状

要求：
- 覆盖主要厂商和产品
- 分析技术趋势
- 评估市场规模
- 识别关键成功因素

→ 自动路由：AnalysisPlanWorkflow
→ 调用：PerceptionSystem/DeepResearch
→ 输出：深度调研报告
```

---

### 2. 竞争分析

```
用户：分析一下我们的主要竞争对手

公司：XXX 科技
行业：企业 SaaS

需要了解：
- 主要竞争对手列表
- 各家的优势和劣势
- 市场份额对比
- 我们的竞争策略建议

→ 自动路由：AnalysisPlanWorkflow
→ 调用链:
   1. PerceptionSystem/DeepResearch (竞品调研)
   2. ThinkingSystem/Council (多角度分析)
   3. ThinkingSystem/RedTeam (风险识别)
   4. PlanningSystem/ComprehensivePlan (竞争策略)
→ 输出：完整竞争分析报告
```

---

### 3. 技术方案设计

```
用户：设计一个高并发的订单系统技术方案

要求：
- 支持 10 万 QPS
- 保证数据一致性
- 考虑容灾备份
- 给出技术选型建议

→ 调用：ThinkPlanWorkflow
→ 调用链:
   1. ThinkingSystem/FirstPrinciples (本质分析)
   2. ThinkingSystem/Council (技术选型对比)
   3. PlanningSystem/ComprehensivePlan (技术方案)
→ 输出：完整技术方案文档
```

---

## 场景示例

### 场景 1：产品开发

```
用户：帮我从头到尾开发一个待办事项应用

要求：
- 功能：任务管理、提醒、分类
- 平台：Web + 移动端
- 技术：React + Node.js
- 时间：2 周 MVP

→ 自动路由：FullCycleWorkflow
→ 阶段输出:
   Phase 1 感知：需求分析 + 竞品调研
   Phase 2 思考：产品定位 + 技术方案
   Phase 3 规划：功能列表 + 开发计划
   Phase 4 执行：代码实现
   Phase 5 验证：测试报告
   Phase 6 复盘：经验总结
→ 输出：完整的应用 + 文档
```

---

### 场景 2：市场分析

```
用户：我要进入一个新的市场，帮我分析一下

行业：智能家居
产品：智能音箱
目标市场：中国市场

→ 自动路由：AnalysisPlanWorkflow
→ 输出:
   - 市场规模分析
   - 竞争格局分析
   - 用户画像
   - 进入策略建议
```

---

### 场景 3：项目复盘

```
用户：项目结束了，帮我做个复盘

项目：电商平台开发
周期：3 个月
团队：8 人
结果：按时上线，但有 3 个延期功能

→ 调用：ReflectionSystem/ProjectRetro
→ 输出:
   - 项目总结
   - 成功经验
   - 失败教训
   - 改进建议
   - 可复用原则
```

---

## 组合示例

### 组合 1：调研 + 规划

```
用户：先调研一下 AI 编程助手的市场，然后给我个进入策略

→ 手动编排:
   1. PerceptionSystem/DeepResearch (市场调研)
   2. ThinkingSystem/Synthesis (机会分析)
   3. PlanningSystem/ComprehensivePlan (进入策略)
```

---

### 组合 2：分析 + 执行 + 验证

```
用户：分析一下这个技术方案的可行性，如果可行就执行，然后验证结果

→ 手动编排:
   1. ThinkingSystem/Council (可行性分析)
   2. ExecutionSystem/TaskExecution (执行)
   3. VerificationSystem/ResultVerification (验证)
```

---

### 组合 3：完整流程 + 迭代

```
用户：帮我做个完整的项目，采用敏捷迭代方式

→ 调用：FullCycleWorkflow (迭代模式)
→ 每轮迭代:
   - 规划：Sprint 计划
   - 执行：开发任务
   - 验证：测试演示
   - 复盘：回顾改进
→ 多轮迭代直到完成
```

---

## 最佳实践

### 1. 明确目标

✅ **好**:
```
帮我开发一个用户管理系统
- 功能：用户 CRUD、权限管理
- 技术栈：React + Node.js + PostgreSQL
- 时间：2 周
- 团队：2 人
```

❌ **差**:
```
帮我做个东西
```

---

### 2. 指定深度

```
标准调研：快速了解概况
深度调研：系统性分析
全面评估：多维度深入分析
```

---

### 3. 提供上下文

✅ **好**:
```
我们公司是一家初创企业，主要做企业 SaaS 服务
现在有 5 人技术团队，预算有限
帮我规划一下技术架构选型
```

❌ **差**:
```
帮我规划技术架构
```

---

### 4. 指定输出格式

```
请用以下格式输出：
1. 执行摘要 (200 字以内)
2. 详细分析
3. 建议列表
4. 参考资料
```

---

### 5. 阶段性确认

```
复杂任务建议：
- 先确认理解是否正确
- 再确认方案是否可行
- 最后确认执行结果
```

---

### 6. 合理利用工作流

| 场景 | 推荐工作流 |
|------|------------|
| 快速检查 | QuickCheckWorkflow |
| 思考方案 | ThinkPlanWorkflow |
| 执行任务 | ExecuteVerifyWorkflow |
| 深度分析 | AnalysisPlanWorkflow |
| 完整项目 | FullCycleWorkflow |

---

### 7. 错误处理

```
如果执行失败：
1. 查看错误信息
2. 检查输入是否正确
3. 尝试简化任务
4. 联系支持团队
```

---

## 示例代码

### Python 调用示例

```python
# 伪代码示例
def call_workflow(workflow_name, params):
    """调用工作流"""
    response = unified_workflow_hub.call(
        workflow=workflow_name,
        params=params
    )
    return response

# 调用快速检查
result = call_workflow(
    "QuickCheckWorkflow",
    {"code": "def hello(): print('world')"}
)

# 调用完整流程
result = call_workflow(
    "FullCycleWorkflow",
    {"goal": "开发一个待办应用"}
)
```

---

## 相关文档

- [README.md](../README.md) - 项目总览
- [API_REFERENCE.md](API_REFERENCE.md) - API 参考
- [ARCHITECTURE.md](ARCHITECTURE.md) - 系统架构

---

<div align="center">

**Examples - 从示例开始，快速上手**

</div>
