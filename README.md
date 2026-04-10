# vibe-coding-init

一键安装 5 大 AI 编程方法论工具 + 智能路由推荐 + 会话记忆 + 工作流引导。

专为通过 vibe coding 做项目的产品经理和非专业开发者设计。

## 安装

```bash
# 通过 Claude Code Plugin Marketplace 安装
/plugin marketplace add <your-repo>/vibe-coding-init
/plugin install vibe-coding-init@vibe-coding-init
```

## 包含的方法论工具

| 工具 | 类型 | 适用场景 |
|------|------|----------|
| **GSD** | CLI (npm) | 快速启动，个人小项目 |
| **OpenSpec** | CLI (npm) | 已有项目，代码→规格 |
| **Specify CLI** | CLI (Python) | 新项目，交互式需求分析 |
| **Superpowers** | Plugin | 全局增强 Claude 能力 |
| **Planning with Files** | Plugin | 轻量级文件任务管理 |

## 核心功能

### 一键安装全部工具

```
/vibe-coding-init:vibe-init
```

### 智能方法论推荐（Vibe Advisor Agent）

```
/vibe-coding-init:vibe-guide
```

自动扫描项目结构、Git 历史和代码特征，给出数据驱动的方法论推荐。

### 查看安装状态 + 冲突检测

```
/vibe-coding-init:vibe-status
```

显示工具版本、检测方法论冲突、展示会话记忆状态。

### 查看具体方法论教程

```
/vibe-coding-init:vibe-guide gsd
/vibe-coding-init:vibe-guide openspec
/vibe-coding-init:vibe-guide speckit
/vibe-coding-init:vibe-guide planning
/vibe-coding-init:vibe-guide superpowers
```

### 会话记忆 (Session Memory)

跨会话持久化项目状态和关键决策：

```
/vibe-coding-init:vibe-save     # 保存当前状态到 .vibe/
/vibe-coding-init:vibe-resume   # 恢复上次会话
```

自动行为（通过 Hooks）：
- **SessionStart**: 检测到 `.vibe/` 时自动恢复上下文
- **Stop**: 自动更新 `.vibe/state.md`
- **PreCompact**: 上下文压缩前自动保存关键信息
- **PostToolUse**: 检测方法论冲突并警告

### 工作流引导

每个方法论都有完整的生命周期引导 Skill：

- `workflow-gsd` — GSD 完整工作流：初始化 → 审查 → 执行 → 收尾
- `workflow-speckit` — Specify CLI 工作流：需求分析 → 规格 → 代码生成 → 验证
- `workflow-openspec` — OpenSpec 工作流：初始化 → 代码分析 → 验证 → 测试
- `workflow-planning` — Planning with Files 工作流：定义 → 执行 → 追踪

### 项目 CLAUDE.md 生成

```
/vibe-coding-init:vibe-setup
```

根据所选方法论自动生成项目级 CLAUDE.md 文件。

### 自动推荐（SessionStart Hook）

每次打开新对话时，插件会自动检测当前项目上下文并推荐合适的方法论。

## 本地开发测试

```bash
claude --plugin-dir ./vibe-coding-init
```

## 系统要求

- **Claude Code**: 必需
- **Node.js**: GSD 和 OpenSpec 需要
- **Python (uv 或 pip)**: Specify CLI 需要

## License

MIT
