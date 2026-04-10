# Changelog

## [2.0.0] - 2026-04-10

### Added
- **会话记忆系统**: `.vibe/` 目录持久化项目状态、决策记录和会话历史
  - `/vibe-save` 保存当前状态
  - `/vibe-resume` 恢复上次会话
  - SessionStart 自动检测并恢复 `.vibe/state.md`
- **扩展 Hook 覆盖**: 
  - `Stop` hook — 自动保存状态（异步，不阻塞）
  - `PreCompact` hook — 上下文压缩前保存关键信息
  - `PostToolUse` hook — 方法论冲突检测（GSD+Specify CLI 冲突、OpenSpec 在新项目中的警告）
- **Vibe Advisor Subagent**: 主动扫描项目代码结构，数据驱动的方法论推荐（替代静态问卷）
- **工作流引导 Skill**: 为 GSD/Specify CLI/OpenSpec/Planning with Files 各提供完整生命周期引导
- **CLAUDE.md 生成** (`/vibe-setup`): 根据所选方法论自动生成项目级 CLAUDE.md
- **MCP Server**: 暴露方法论状态工具，支持跨插件集成
- **bin/vibe CLI 快捷方式**: `vibe status`, `vibe save`, `vibe detect`, `vibe resume`
- **settings.json**: 可选配置 vibe-advisor 为默认 agent

### Changed
- **Spec Kit 重命名为 Specify CLI**: 避免与 GitHub 官方 Spec Kit 命名冲突
- **增强 /vibe-status**: 显示工具版本号、冲突检测、`.vibe/` 会话状态
- **语言支持**: 从"始终中文"改为自动匹配用户语言（中文为默认）
- `/vibe-guide` 无参数时委托给 vibe-advisor subagent 进行智能推荐

## [1.0.0] - 2026-03-10

### Added
- 一键安装 5 大方法论工具 (`/vibe-init`)
- 安装状态检查 (`/vibe-status`)
- 交互式方法论选择引导 (`/vibe-guide`)
- 具体方法论使用教程 (`/vibe-guide [name]`)
- SessionStart Hook 智能检测项目上下文并推荐方法论
- 智能路由技能 (vibe-router) 供 Claude 调用
- 完整的 5 个方法论参考文档和中文决策树
- 支持 CLI 工具 (GSD, OpenSpec, Specify CLI) 和插件 (Superpowers, Planning with Files)
