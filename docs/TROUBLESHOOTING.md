# Troubleshooting Guide

故障排除指南。

---

## 📋 目录

- [快速诊断](#快速诊断)
- [常见问题](#常见问题)
- [错误码参考](#错误码参考)
- [日志分析](#日志分析)
- [性能问题](#性能问题)
- [获取帮助](#获取帮助)

---

## 快速诊断

### 诊断流程图

```
问题发生
    │
    ▼
┌─────────────────┐
│ 1. 识别问题类型 │
└────────┬────────┘
         │
    ┌────┴────┐
    │         │
    ▼         ▼
功能问题   性能问题
    │         │
    ▼         ▼
查看错误码  检查资源
    │         │
    ▼         ▼
参考解决方案  优化配置
```

### 问题分类

| 类型 | 症状 | 排查方向 |
|------|------|----------|
| 功能问题 | 能力调用失败 | 错误码、输入参数 |
| 性能问题 | 响应慢、超时 | 资源、网络、配置 |
| 数据问题 | 结果不准确 | 数据源、处理逻辑 |
| 配置问题 | 无法启动 | 配置文件、环境变量 |

---

## 常见问题

### 安装问题

#### Q1: 安装后找不到 Skill

**症状**: Claude Code 无法识别 Unified-Workflow-Hub

**排查步骤**:
```bash
# 1. 检查安装路径
ls ~/.claude/skills/Unified-Workflow-Hub/skill/

# 2. 检查 SKILL.md 是否存在
cat ~/.claude/skills/Unified-Workflow-Hub/skill/SKILL.md

# 3. 检查文件权限
chmod -R 755 ~/.claude/skills/Unified-Workflow-Hub/
```

**解决方案**:
```bash
# 重新安装
cp -r Unified-Workflow-Hub ~/.claude/skills/
```

---

#### Q2: 更新后出现兼容性问题

**症状**: 更新后某些功能异常

**解决方案**:
```bash
# 1. 清除缓存
rm -rf ~/.claude/cache/

# 2. 重启 Claude Code

# 3. 如问题持续，回滚到上一版本
git checkout <previous-version>
```

---

### 路由问题

#### Q3: 路由到错误的工作流

**症状**: 输入"检查代码"但调用了 FullCycleWorkflow

**排查步骤**:
1. 检查触发词是否明确
2. 查看路由日志
3. 确认上下文无干扰

**解决方案**:
```
明确指定工作流:
→ Unified-Workflow-Hub/Workflows/QuickCheckWorkflow
```

---

#### Q4: 路由失败，使用默认工作流

**症状**: 总是路由到 FullCycleWorkflow

**可能原因**:
- 触发词不明确
- 意图识别失败

**解决方案**:
```
提供更明确的输入:
❌ "帮我弄一下"
✅ "帮我快速检查一下这个代码"
```

---

### 能力调用问题

#### Q5: 能力调用超时

**症状**: 能力调用超过设定超时时间

**排查步骤**:
```bash
# 检查网络
ping api.example.com

# 检查能力状态
curl -X GET /health
```

**解决方案**:
1. 增加超时配置
2. 检查网络连接
3. 重试或降级

---

#### Q6: 能力返回空结果

**症状**: 能力调用成功但返回空数据

**可能原因**:
- 输入参数问题
- 数据源问题
- 处理逻辑问题

**解决方案**:
```
1. 检查输入参数
2. 验证数据源连接
3. 查看详细日志
```

---

### 状态管理问题

#### Q7: 状态无法保存

**症状**: 断点续传失败

**排查步骤**:
```bash
# 检查存储权限
ls -la ~/.claude/pai-os/state/

# 检查磁盘空间
df -h
```

**解决方案**:
```bash
# 修复权限
chmod 755 ~/.claude/pai-os/state/

# 清理空间
rm -rf ~/.claude/pai-os/state/old-projects/
```

---

#### Q8: 断点续传失败

**症状**: 从中断处恢复时出错

**解决方案**:
```
1. 手动加载最近 checkpoint
2. 检查 checkpoint 完整性
3. 必要时从头开始
```

---

### 性能问题

#### Q9: 响应时间过长

**症状**: 工作流执行时间远超预期

**排查步骤**:
```bash
# 检查系统负载
top

# 检查网络延迟
ping -c 4 api.example.com

# 查看能力执行时间
cat logs/execution.log | grep "execution_time"
```

**解决方案**:
1. 优化输入（减少不必要内容）
2. 使用快速模式（如适用）
3. 并行执行独立任务

---

#### Q10: 内存占用过高

**症状**: 系统内存持续增长

**解决方案**:
```bash
# 1. 清理旧状态
rm -rf ~/.claude/pai-os/state/completed-projects/

# 2. 限制并发任务数
# 在配置中设置 max_concurrent_tasks

# 3. 重启服务
```

---

## 错误码参考

### 通用错误码

| 错误码 | 说明 | 解决方案 |
|--------|------|----------|
| `UWH-001` | 参数缺失 | 检查必填参数 |
| `UWH-002` | 参数类型错误 | 检查参数类型 |
| `UWH-003` | 能力不存在 | 检查能力名称 |
| `UWH-004` | 超时 | 增加超时或重试 |
| `UWH-005` | 内部错误 | 联系支持团队 |

### 子系统错误码

| 错误码 | 子系统 | 说明 | 解决方案 |
|--------|--------|------|----------|
| `PER-001` | Perception | 搜索失败 | 检查网络/数据源 |
| `PER-002` | Perception | 数据源不可用 | 切换备用数据源 |
| `THK-001` | Thinking | 分析失败 | 简化问题/重试 |
| `PLN-001` | Planning | 规划失败 | 检查约束条件 |
| `EXE-001` | Execution | 执行失败 | 查看错误详情 |
| `VER-001` | Verification | 验证失败 | 检查验证标准 |
| `REF-001` | Reflection | 复盘失败 | 检查项目数据 |

---

## 日志分析

### 日志位置

```
~/.claude/logs/
├── unified-workflow-hub/
│   ├── app.log           # 应用日志
│   ├── error.log         # 错误日志
│   ├── access.log        # 访问日志
│   └── performance.log   # 性能日志
```

### 日志级别

| 级别 | 说明 | 用途 |
|------|------|------|
| ERROR | 错误 | 需要立即处理的问题 |
| WARN | 警告 | 可能影响功能的问题 |
| INFO | 信息 | 正常操作记录 |
| DEBUG | 调试 | 详细调试信息 |

### 日志格式

```
[时间戳] [级别] [组件] 消息
示例:
[2025-02-15T10:30:00Z] [ERROR] [Router] Failed to route request: missing trigger word
```

### 常用日志命令

```bash
# 查看最近错误
tail -100 error.log

# 搜索特定错误
grep "UWH-001" app.log

# 实时查看日志
tail -f app.log

# 按时间过滤
grep "2025-02-15T10:" app.log
```

---

## 性能问题

### 性能诊断

```bash
# 检查响应时间
curl -w "@curl-format.txt" -o /dev/null -s "http://localhost/health"

# 检查并发能力
ab -n 1000 -c 10 http://localhost/

# 检查资源使用
top -pid $(pgrep unified-workflow)
```

### 性能优化建议

| 问题 | 优化方案 |
|------|----------|
| 响应慢 | 启用缓存、并行执行 |
| 超时 | 增加超时、简化任务 |
| 内存高 | 限制并发、定期清理 |
| CPU 高 | 优化算法、减少计算 |

---

## 获取帮助

### 自助排查

1. 查看本文档
2. 搜索 GitHub Issues
3. 查看日志

### 寻求帮助

如果以上方法无法解决问题：

1. **GitHub Issues**
   - 搜索是否已有类似问题
   - 创建新 Issue（使用模板）

2. **Discord 社区**
   - 加入社区 Discord
   - 在 #help 频道提问

3. **邮件支持**
   - 发送详细问题描述到 support@example.com

### 问题报告模板

```markdown
### 问题描述
[详细描述问题]

### 复现步骤
1. 步骤 1
2. 步骤 2
3. 步骤 3

### 预期行为
[应该发生什么]

### 实际行为
[实际发生了什么]

### 环境信息
- OS: macOS 14.0
- Claude Code Version: 1.0.0
- Unified-Workflow-Hub Version: 1.0.0

### 日志
[相关日志片段]

### 已尝试的解决方案
[已经尝试过哪些方法]
```

---

<div align="center">

**Troubleshooting Guide - 快速定位和解决问题**

</div>
