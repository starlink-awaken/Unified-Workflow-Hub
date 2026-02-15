# QuickCheckWorkflow - 快速检查工作流

快速验证/检查工作流，适用于简单任务。

## 概述

```
触发: "检查一下"、"有没有问题"、"快速验证"
复杂度: ⭐
```

## 流程

```
用户输入
    │
    ▼
意图识别 → 选择验证方式 → 执行验证 → 返回结果
```

## 执行步骤

### Step 1: 意图识别

1. 提取关键词
2. 判断验证类型
3. 选择子系统

### Step 2: 验证执行

| 输入类型 | 调用能力 |
|----------|----------|
| 代码 | VerificationSystem/CodeVerification |
| 逻辑 | VerificationSystem/LogicVerification |
| 结果 | VerificationSystem/ResultVerification |
| 质量 | VerificationSystem/QualityVerification |

### Step 3: 返回结果

- 验证状态 (通过/失败)
- 问题列表
- 改进建议

## 输出格式

```markdown
# 快速检查报告

## 验证结果
| 检查项 | 状态 | 说明 |
|--------|------|------|
| ... | ✓/✗ | ... |

## 评分
- 综合评分: X/100

## 建议
- 改进项1
- 改进项2
```

## 错误处理

| 错误 | 处理方式 |
|------|----------|
| 验证超时 | 返回超时状态 + 已完成的检查 |
| 部分失败 | 返回部分结果 + 失败原因 |
