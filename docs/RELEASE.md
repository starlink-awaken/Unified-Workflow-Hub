# Release Process

版本发布流程文档。

---

## 📋 目录

- [版本规范](#版本规范)
- [发布流程](#发布流程)
- [发布清单](#发布清单)
- [紧急发布](#紧急发布)
- [发布后检查](#发布后检查)

---

## 版本规范

遵循 [Semantic Versioning 2.0.0](https://semver.org/) 规范。

### 版本号格式

```
MAJOR.MINOR.PATCH
  │      │     │
  │      │     └─ 向后兼容的 Bug 修复
  │      └─────── 向后兼容的新功能
  └────────────── 不兼容的 API 修改

示例：1.0.0, 1.2.3, 2.0.0
```

### 版本类型

| 类型 | 说明 | 示例 |
|------|------|------|
| MAJOR | 重大版本，不兼容修改 | 2.0.0 |
| MINOR | 功能版本，新功能 | 1.2.0 |
| PATCH | 修复版本，Bug 修复 | 1.2.3 |
| PRE-RELEASE | 预发布版本 | 1.0.0-beta.1 |

### 提交类型与版本

| 提交类型 | 影响版本 | 示例 |
|----------|----------|------|
| `feat:` | MINOR | `feat: add new workflow` |
| `fix:` | PATCH | `fix: resolve routing issue` |
| `BREAKING CHANGE` | MAJOR | `feat: new API with breaking changes` |

---

## 发布流程

### 标准发布流程

```
┌─────────────┐
│ 1. 准备阶段 │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ 2. 测试验证 │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ 3. 文档更新 │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ 4. 版本标记 │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ 5. 发布部署 │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│ 6. 发布通知 │
└─────────────┘
```

---

### 详细步骤

#### 1. 准备阶段

**检查项目**:
```bash
# 确保在 main 分支
git checkout main
git pull origin main

# 运行验证脚本
./scripts/validate.sh

# 运行测试
npm test  # 或相应测试命令
```

**检查清单**:
- [ ] 所有 CI 检查通过
- [ ] 无未解决的严重 Issue
- [ ] 文档已更新
- [ ] CHANGELOG 已准备

---

#### 2. 测试验证

**运行完整测试**:
```bash
# 单元测试
npm run test:unit

# 集成测试
npm run test:integration

# E2E 测试
npm run test:e2e
```

**验证关键功能**:
- [ ] QuickCheckWorkflow 正常工作
- [ ] FullCycleWorkflow 正常工作
- [ ] 路由系统正常
- [ ] 状态管理正常

---

#### 3. 文档更新

**更新 CHANGELOG.md**:

```markdown
## [1.1.0] - 2025-02-20

### Added
- 新功能描述

### Changed
- 变更描述

### Fixed
- 修复描述
```

**更新版本号**:

在 `skill/SKILL.md` 中更新：
```markdown
版本：1.1.0 | 状态：✅ 生产就绪
```

---

#### 4. 版本标记

**创建版本提交**:
```bash
# 提交变更
git add .
git commit -m "release: v1.1.0"

# 标记版本
git tag -a v1.1.0 -m "Release v1.1.0"

# 推送标签
git push origin main --tags
```

---

#### 5. 发布部署

**GitHub Release**:

1. 访问 https://github.com/yourusername/Unified-Workflow-Hub/releases
2. 点击 "Create a new release"
3. 选择刚推送的标签
4. 填写发布说明（从 CHANGELOG 复制）
5. 点击 "Publish release"

**CI/CD 自动发布**:

如果使用 GitHub Actions，推送标签后会自动：
- 运行测试
- 构建产物
- 创建 Release

---

#### 6. 发布通知

**通知渠道**:

- [ ] GitHub Release 页面
- [ ] Discord 社区
- [ ] Twitter/社交媒体
- [ ] 邮件列表（如有）

**发布通知模板**:

```
🎉 Unified-Workflow-Hub v1.1.0 发布！

新功能:
- 新功能 1
- 新功能 2

改进:
- 改进 1
- 改进 2

查看详情：https://github.com/yourusername/Unified-Workflow-Hub/releases/tag/v1.1.0
```

---

## 发布清单

### 标准发布清单

#### 发布前

- [ ] 所有测试通过
- [ ] 代码审查完成
- [ ] 文档已更新
- [ ] CHANGELOG 已更新
- [ ] 性能基准测试通过
- [ ] 安全扫描通过

#### 发布中

- [ ] 版本提交创建
- [ ] Git 标签创建
- [ ] 推送到远程
- [ ] GitHub Release 创建

#### 发布后

- [ ] 验证 Release 页面
- [ ] 运行冒烟测试
- [ ] 发送发布通知
- [ ] 监控错误报告

---

## 紧急发布

### 热修复流程

对于严重 Bug 的紧急修复：

```
1. 创建 hotfix 分支
   git checkout -b hotfix/issue-xxx main

2. 修复 Bug
   - 最小化修改
   - 添加测试

3. 快速审查
   - 至少 1 人审查
   - 重点测试修复内容

4. 合并并发布
   git checkout main
   git merge hotfix/issue-xxx
   git tag -a v1.0.1 -m "Hotfix v1.0.1"
   git push origin main --tags
```

### 紧急发布标准

符合以下情况之一可紧急发布：

- 安全漏洞
- 数据丢失风险
- 核心功能完全不可用
- 影响 > 50% 用户的严重问题

---

## 发布后检查

### 监控指标

发布后 24 小时内监控：

| 指标 | 告警阈值 |
|------|----------|
| 错误率 | > 5% |
| 响应时间 | P95 > 2x 基准 |
| 成功率 | < 95% |
| 用户报告 | > 5 个相同问题 |

### 回滚流程

如果需要回滚：

```bash
# 1. 确认回滚目标版本
git tag -l  # 查看可用标签

# 2. 创建回滚提交
git checkout main
git revert HEAD
git push origin main

# 3. 标记回滚版本
git tag -a v1.1.1-rollback -m "Rollback v1.1.0"
git push origin --tags

# 4. 通知用户
```

---

## 版本兼容性

### 兼容性矩阵

| 版本 | Claude Code | 最低要求 |
|------|-------------|----------|
| 1.0.x | 1.0+ | - |

### 弃用政策

- 功能弃用提前 1 个版本通知
- 弃用功能保留至少 2 个版本
- 重大变更在 MAJOR 版本中发布

---

## 自动化发布

### GitHub Actions 配置

`.github/workflows/release.yml`:

```yaml
name: Release

on:
  push:
    tags:
      - 'v*'

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Create Release
        uses: softprops/action-gh-release@v1
        with:
          generate_release_notes: true
```

---

## 相关文档

- [CHANGELOG.md](CHANGELOG.md) - 变更日志
- [CONTRIBUTING.md](CONTRIBUTING.md) - 贡献指南
- [.github/workflows/ci-cd.yml](.github/workflows/ci-cd.yml) - CI/CD 配置

---

<div align="center">

**Release Process - 标准化发布流程**

</div>
