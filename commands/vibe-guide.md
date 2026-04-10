# /vibe-guide [name] — 方法论使用指南

## Description
Interactive guide to help choose and use the right development methodology. Without arguments, launches the Vibe Advisor agent for data-driven recommendations. With a methodology name, shows the detailed usage guide.

## Arguments
Optional: methodology name — one of `superpowers`, `planning`, `gsd`, `openspec`, `speckit`

## Instructions

You are executing the `/vibe-guide` command. Your responses should be in **Chinese**.

### Mode 1: No arguments — Vibe Advisor 智能推荐

If no argument is provided, delegate to the **vibe-advisor** agent for intelligent, data-driven methodology recommendations.

The vibe-advisor agent will:
1. Automatically scan the project structure, git history, and file types
2. Detect any existing methodology artifacts
3. Analyze project scale and maturity
4. Provide an opinionated recommendation with reasoning

Simply invoke the vibe-advisor agent and let it handle the analysis and recommendation process.

If the vibe-advisor agent is not available, fall back to an interactive Q&A session. Ask these questions one at a time:

**问题 1**: 你的项目处于什么阶段？
- 🆕 还没开始写代码，只有想法
- 📝 刚开始，写了一些代码（< 1000 行）
- 🏗️ 项目已经有一定规模了
- 🔧 想改进/重构现有项目

**问题 2**: 你的项目规模大概是？
- 🎯 小项目（一个周末能做完）
- 📦 中等项目（需要 1-2 周）
- 🏢 大项目（需要更长时间）

**问题 3**: 你更看重什么？
- ⚡ 速度优先，快速出成果
- 📋 流程清晰，步骤明确
- 🔍 质量优先，需要测试保障
- 📖 文档完善，方便后续维护

**问题 4**: 开发方式？
- 👤 个人项目，自己一个人做
- 👥 团队项目，需要协作

Based on answers, recommend 1-2 methodologies with reasoning. Use this decision matrix:

| 场景 | 首选推荐 | 备选推荐 |
|------|----------|----------|
| 新项目 + 小规模 + 速度优先 | GSD | Superpowers |
| 新项目 + 中大规模 + 流程/文档 | Specify CLI | OpenSpec |
| 新项目 + 质量优先 | Specify CLI | GSD |
| 已有项目 + 重构/维护 | OpenSpec | Planning with Files |
| 已有项目 + 新功能开发 | Planning with Files | GSD |
| 团队项目 | Specify CLI / OpenSpec | Planning with Files |
| 个人 + 速度优先 | GSD | Superpowers |
| 需要测试保障 | OpenSpec | Specify CLI |

For each recommended methodology, provide:
- 为什么推荐（1-2 句话）
- 启动命令
- 核心工作流（3-5 步）

### Mode 2: With argument — Show specific methodology guide

Read the reference file for context:
```
${CLAUDE_PLUGIN_ROOT}/skills/vibe-router/reference.md
```

Then display the guide for the specified methodology in Chinese. Include:

#### For `gsd` (GSD - Get Shit Done):
- **简介**: 极简主义方法论，用 AI 生成项目计划和需求文档
- **安装确认**: `npm list -g get-shit-done-cc` 或 `npx get-shit-done-cc --version`
- **初始化**: `npx get-shit-done-cc --claude`（会在项目中创建 `.planning/` 目录）
- **核心工作流**:
  1. 运行 GSD 初始化，AI 会问你问题来了解项目
  2. 自动生成 `PROJECT.md` 和 `REQUIREMENTS.md`
  3. 在 `.planning/` 下生成任务清单
  4. 逐个完成任务，Claude 会参考计划文件
- **常用命令**: 直接告诉 Claude 下一个要做的事

#### For `openspec` (OpenSpec):
- **简介**: 从代码逆向生成规格文档，适合已有项目
- **安装确认**: `openspec --version`
- **初始化**: `openspec init`
- **核心工作流**:
  1. `openspec init` — 初始化规格文档框架
  2. `openspec evolve` — 让 AI 分析代码并演进规格
  3. `openspec verify` — 验证代码与规格是否一致
  4. `openspec test` — 生成测试用例
- **常用命令**: `openspec evolve`, `openspec verify`, `openspec status`

#### For `speckit` (Specify CLI):
- **简介**: 交互式需求分析工具，从对话中提炼规格文档
- **安装确认**: `specify --version`
- **初始化**: `specify init`
- **核心工作流**:
  1. `specify init` — 启动交互式需求分析
  2. AI 会问你一系列问题来理解需求
  3. 自动生成 `.specify/` 下的规格文档
  4. `specify build` — 根据规格生成代码
  5. `specify status` — 查看进度
- **常用命令**: `specify init`, `specify build`, `specify status`, `specify evolve`

#### For `planning` (Planning with Files):
- **简介**: 轻量级文件驱动的任务管理
- **安装确认**: 作为 Claude Code 插件安装
- **初始化**: 直接告诉 Claude 你要做什么
- **核心工作流**:
  1. 描述你的任务给 Claude
  2. Claude 自动创建 `task_plan.md`（任务计划）
  3. 开发过程中 Claude 更新 `progress.md`
  4. 研究发现记录在 `findings.md`
  5. 任务完成后自动更新状态
- **特点**: 无需额外 CLI，Claude 直接管理文件

#### For `superpowers` (Superpowers):
- **简介**: 增强 Claude Code 的全局能力插件
- **安装确认**: 检查 `~/.config/superpowers/` 是否存在
- **初始化**: 通过 `/plugin` 命令安装
- **核心工作流**:
  1. 安装后自动生效
  2. 增强 Claude 的代码理解和生成能力
  3. 提供额外的代码分析工具
- **特点**: 全局生效，与其他方法论可以叠加使用
