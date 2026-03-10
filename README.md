# vibe-coding-init

一键安装 5 大 AI 编程方法论工具 + 智能路由推荐。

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
| **Spec Kit** | CLI (Python) | 新项目，交互式需求分析 |
| **Superpowers** | Plugin | 全局增强 Claude 能力 |
| **Planning with Files** | Plugin | 轻量级文件任务管理 |

## 使用

### 一键安装全部工具

```
/vibe-coding-init:vibe-init
```

### 查看安装状态

```
/vibe-coding-init:vibe-status
```

### 选择方法论（交互式引导）

```
/vibe-coding-init:vibe-guide
```

### 查看具体方法论教程

```
/vibe-coding-init:vibe-guide gsd
/vibe-coding-init:vibe-guide openspec
/vibe-coding-init:vibe-guide speckit
/vibe-coding-init:vibe-guide planning
/vibe-coding-init:vibe-guide superpowers
```

### 自动推荐（SessionStart Hook）

每次打开新对话时，插件会自动检测当前项目上下文并推荐合适的方法论。

## 本地开发测试

```bash
claude --plugin-dir ./vibe-coding-init
```

## 系统要求

- **Claude Code**: 必需
- **Node.js**: GSD 和 OpenSpec 需要
- **Python (uv 或 pip)**: Spec Kit 需要

## License

MIT
