# Frequently Asked Questions

常见问题解答。

---

## 📋 目录

- [入门问题](#入门问题)
- [使用问题](#使用问题)
- [技术问题](#技术问题)
- [贡献问题](#贡献问题)
- [其他问题](#其他问题)

---

## 入门问题

### Q1: Unified-Workflow-Hub 是什么？

**A**: Unified-Workflow-Hub 是一个企业级 AI 能力编排平台，通过统一入口整合 6 大核心子系统（感知、思考、规划、执行、验证、复盘），为复杂 AI 工作流提供完整的解决方案。

---

### Q2: 如何安装？

**A**: 
```bash
# 1. 克隆项目
git clone https://github.com/yourusername/Unified-Workflow-Hub.git

# 2. 复制到 Claude Code Skills 目录
cp -r Unified-Workflow-Hub ~/.claude/skills/

# 3. 验证安装
ls ~/.claude/skills/Unified-Workflow-Hub/skill/
```

详见 [README.md](../README.md)。

---

### Q3: 需要付费吗？

**A**: 不需要。Unified-Workflow-Hub 是开源项目，采用 MIT 许可证，可以免费用于个人和商业用途。

---

### Q4: 支持哪些平台？

**A**: 
- ✅ Claude Code
- ✅ 兼容的 AI 助手环境
- 🔄 其他平台（计划中）

---

### Q5: 有什么前置要求？

**A**: 
- Claude Code 或兼容环境
- 网络连接（用于感知系统）
- 可选：个人知识库配置

---

## 使用问题

### Q6: 如何选择合适的工作流？

**A**: 根据任务复杂度选择：

| 复杂度 | 工作流 | 场景 |
|--------|--------|------|
| ⭐ | QuickCheckWorkflow | 快速检查 |
| ⭐⭐ | ThinkPlanWorkflow | 思考规划 |
| ⭐⭐⭐ | ExecuteVerifyWorkflow | 执行验证 |
| ⭐⭐⭐⭐ | AnalysisPlanWorkflow | 深度分析 |
| ⭐⭐⭐⭐⭐ | FullCycleWorkflow | 完整流程 |

---

### Q7: 为什么路由到错误的工作流？

**A**: 可能的原因：
1. 触发词不明确
2. 上下文干扰
3. 意图识别错误

**解决方案**: 明确指定工作流
```
→ Unified-Workflow-Hub/Workflows/QuickCheckWorkflow
```

---

### Q8: 如何直接调用子系统能力？

**A**: 
```
→ Unified-Workflow-Hub/ThinkingSystem/FirstPrinciples
  query: "用户增长的本质是什么？"
```

详见 [API_REFERENCE.md](API_REFERENCE.md)。

---

### Q9: 执行中断了怎么办？

**A**: FullCycleWorkflow 支持断点续传：
1. 系统会自动保存状态
2. 重新触发相同输入
3. 从断点处继续执行

---

### Q10: 如何查看执行进度？

**A**: 
```
→ ExecutionSystem/ProgressTracking
  project_id: "your-project-id"
```

---

## 技术问题

### Q11: 状态数据存储在哪里？

**A**: 
```
~/.claude/pai-os/state/{project-id}/
├── state.json
├── progress.json
└── checkpoints/
```

---

### Q12: 如何配置超时时间？

**A**: 在调用时指定：
```
→ Unified-Workflow-Hub/PerceptionSystem/DeepResearch
  topic: "..."
  timeout: 180s
```

---

### Q13: 支持自定义能力吗？

**A**: 当前版本不支持，计划在 v2.0 中支持插件系统。

---

### Q14: 如何查看日志？

**A**: 
```bash
# 查看应用日志
cat ~/.claude/logs/unified-workflow-hub/app.log

# 实时查看
tail -f ~/.claude/logs/unified-workflow-hub/app.log
```

---

### Q15: 性能如何？

**A**: 详见 [PERFORMANCE.md](PERFORMANCE.md)。

关键指标：
- QuickCheckWorkflow: P50 < 1s
- FullCycleWorkflow: P50 < 60s
- 整体成功率：99.5%

---

### Q16: 如何优化性能？

**A**: 
1. 启用缓存
2. 并行执行独立任务
3. 合理设置超时
4. 定期清理状态

详见 [PERFORMANCE.md](PERFORMANCE.md#优化建议)。

---

### Q17: 支持离线使用吗？

**A**: 部分支持：
- ✅ 思考、规划、验证、复盘系统可离线
- ❌ 感知系统需要网络

---

### Q18: 数据安全性如何保证？

**A**: 
- 本地存储：状态数据存储在本地
- 加密传输：使用 HTTPS
- 最小权限：仅请求必要权限
- 无数据收集：不收集用户数据

详见 [SECURITY.md](../SECURITY.md)。

---

## 贡献问题

### Q19: 如何贡献代码？

**A**: 
1. Fork 项目
2. 创建分支
3. 提交修改
4. 创建 PR

详见 [CONTRIBUTING.md](../CONTRIBUTING.md)。

---

### Q20: 需要签 CLA 吗？

**A**: 不需要。我们采用 DCO (Developer Certificate of Origin)。

---

### Q21: 如何报告 Bug？

**A**: 
1. 查看是否已有类似 Issue
2. 创建新 Issue（使用 Bug 模板）
3. 提供详细信息

[创建 Issue](https://github.com/yourusername/Unified-Workflow-Hub/issues)

---

### Q22: 如何提出功能建议？

**A**: 
1. 在 GitHub Discussions 发起讨论
2. 或在 Issues 中创建 Feature Request

[发起讨论](https://github.com/yourusername/Unified-Workflow-Hub/discussions)

---

### Q23: 贡献后多久能被合并？

**A**: 
- 简单修改：1-3 天
- 功能添加：1-2 周
- 大型重构：视情况而定

---

## 其他问题

### Q24: 有社区吗？

**A**: 
- 💬 Discord: [加入社区](https://discord.gg/your-community)
- 🐦 Twitter: [@YourProject](https://twitter.com/your-project)
- 📧 邮件：support@example.com

---

### Q25: 有企业支持吗？

**A**: 是的，提供企业支持计划：
- SLA 保障
- 专属支持渠道
- 定制培训

联系 enterprise@example.com 了解详情。

---

### Q26: 如何获取更新通知？

**A**: 
1. Watch GitHub 仓库
2. 订阅 Release RSS
3. 关注社交媒体

---

### Q27: 许可证是什么？

**A**: MIT 许可证。可以：
- ✅ 商业使用
- ✅ 修改
- ✅ 分发
- ✅ 私有使用

详见 [LICENSE](../LICENSE)。

---

### Q28: 可以商用吗？

**A**: 可以。MIT 许可证允许免费用于商业用途。

---

### Q29: 如何引用这个项目？

**A**: 
```bibtex
@software{Unified-Workflow-Hub,
  title = {Unified-Workflow-Hub},
  author = {Unified-Workflow-Hub Team},
  year = {2025},
  url = {https://github.com/yourusername/Unified-Workflow-Hub}
}
```

---

### Q30: 还有其他问题怎么办？

**A**: 
1. 查看文档：[README.md](../README.md)
2. 搜索 Issues
3. 在 Discord 提问
4. 发送邮件到 support@example.com

---

## 快速链接

| 文档 | 说明 |
|------|------|
| [README.md](../README.md) | 项目总览 |
| [CONTRIBUTING.md](../CONTRIBUTING.md) | 贡献指南 |
| [API_REFERENCE.md](API_REFERENCE.md) | API 参考 |
| [EXAMPLES.md](EXAMPLES.md) | 使用示例 |
| [TROUBLESHOOTING.md](TROUBLESHOOTING.md) | 故障排除 |
| [PERFORMANCE.md](PERFORMANCE.md) | 性能基准 |

---

<div align="center">

**FAQ - 常见问题快速解答**

[🔝 返回顶部](#frequently-asked-questions)

</div>
