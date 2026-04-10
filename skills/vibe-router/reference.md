# 5 大 AI 编程方法论工具 — 完整参考

## 1. GSD (Get Shit Done)

**定位**: 极简主义方法论，用 AI 快速生成项目计划和需求文档，然后直接开干。

**核心理念**: 少废话，多写码。通过 AI 对话快速明确需求，生成结构化计划文件，然后按清单逐步执行。

**适用场景**:
- 个人小型项目
- 快速原型开发
- 黑客松 / 周末项目
- 已经想清楚要做什么，需要快速执行

**文件结构**:
```
项目根目录/
├── PROJECT.md          # 项目概述
├── REQUIREMENTS.md     # 需求文档
└── .planning/
    ├── tasks/          # 任务清单
    └── ...
```

**安装**: `npx get-shit-done-cc@latest --claude --global`

**核心命令**:
- `npx get-shit-done-cc --claude` — 初始化项目计划
- 之后直接与 Claude 对话，它会参考 `.planning/` 目录中的文件

**工作流**:
1. 运行 GSD 初始化 → AI 问你几个问题
2. 自动生成项目文档和任务清单
3. 按任务清单逐个完成
4. 每完成一个任务，更新清单状态

---

## 2. OpenSpec

**定位**: 从现有代码逆向生成规格文档，适合已有项目的规范化管理。

**核心理念**: 代码是真相。从代码出发，AI 分析并生成规格文档，然后持续验证代码与规格的一致性。

**适用场景**:
- 已有项目需要补文档
- 代码重构前需要理解现状
- 需要确保代码与规格一致
- 需要自动生成测试用例

**文件结构**:
```
项目根目录/
├── openspec/
│   ├── spec.md         # 主规格文档
│   ├── components/     # 组件规格
│   └── tests/          # 生成的测试
```

**安装**: `npm install -g @fission-ai/openspec@latest`

**核心命令**:
- `openspec init` — 初始化规格框架
- `openspec evolve` — AI 分析代码，演进规格
- `openspec verify` — 验证代码与规格一致性
- `openspec test` — 从规格生成测试
- `openspec status` — 查看当前状态

**工作流**:
1. `openspec init` 初始化
2. `openspec evolve` 让 AI 分析现有代码
3. 审查生成的规格文档
4. 开发新功能时先更新规格
5. `openspec verify` 确保一致性

---

## 3. Specify CLI (formerly Spec Kit)

**定位**: 交互式需求分析工具，通过 AI 对话提炼出完整的规格文档。

**核心理念**: 好的软件始于好的需求。通过结构化对话，帮你从模糊想法变成清晰规格。

**适用场景**:
- 从零开始的新项目
- 需求不够明确，需要梳理
- 重视文档和规格完整性
- 团队协作需要共同理解

**文件结构**:
```
项目根目录/
├── .specify/
│   ├── spec.md         # 主规格文档
│   ├── features/       # 功能规格
│   ├── api/            # API 规格
│   └── ui/             # UI 规格
```

**安装**: `uv tool install specify-cli --from git+https://github.com/nicholascpark/specify-cli.git`

**核心命令**:
- `specify init` — 启动交互式需求分析
- `specify build` — 根据规格生成代码
- `specify status` — 查看项目进度
- `specify evolve` — 演进规格文档
- `specify validate` — 验证规格完整性

**工作流**:
1. `specify init` 启动交互式对话
2. AI 引导你回答一系列问题
3. 自动生成结构化规格文档
4. 审查和调整规格
5. `specify build` 根据规格生成代码
6. 迭代 evolve → build → validate

---

## 4. Planning with Files

**定位**: 轻量级文件驱动的任务管理，用 Markdown 文件跟踪开发进度。

**核心理念**: 用最简单的方式管理开发流程 — Markdown 文件。无需额外 CLI 工具，Claude 直接读写计划文件。

**适用场景**:
- 需要轻量级任务跟踪
- 不想安装额外 CLI 工具
- 已有项目需要添加新功能
- 喜欢文件驱动的工作方式

**文件结构**:
```
项目根目录/
├── task_plan.md        # 任务计划
├── progress.md         # 进度记录
└── findings.md         # 研究发现
```

**安装**: Claude Code 插件（通过 `/plugin` 命令安装）

**核心特点**:
- 无需 CLI 命令，直接与 Claude 对话
- Claude 自动创建和更新计划文件
- 支持多任务并行跟踪
- 完成后自动归档

**工作流**:
1. 告诉 Claude 你要做什么
2. Claude 创建 `task_plan.md` 分解任务
3. 开发过程中 Claude 更新 `progress.md`
4. 研究发现记录在 `findings.md`
5. 任务完成后自动更新状态

---

## 5. Superpowers

**定位**: 增强 Claude Code 全局能力的插件集合。

**核心理念**: 不是一个方法论，而是 Claude Code 的能力增强。安装后全局生效，让 Claude 更强大。

**适用场景**:
- 想让 Claude Code 更强大
- 希望更好的代码分析能力
- 需要增强的开发辅助功能
- 可以与任何方法论叠加使用

**安装**: Claude Code 插件（通过 `/plugin` 命令安装）

**核心特点**:
- 安装即生效，无需额外配置
- 增强代码理解和生成能力
- 提供额外的分析工具
- 与其他方法论互不冲突，可叠加使用

**工作流**:
1. 通过 `/plugin` 安装
2. 自动增强 Claude 能力
3. 正常开发即可享受增强效果

---

## 对比总结

| 维度 | GSD | OpenSpec | Specify CLI | Planning | Superpowers |
|------|-----|----------|----------|----------|-------------|
| **学习曲线** | ⭐ 极低 | ⭐⭐ 低 | ⭐⭐ 低 | ⭐ 极低 | ⭐ 极低 |
| **适合阶段** | 新项目 | 已有项目 | 新项目   | 任何阶段 | 任何阶段 |
| **规格完整度** | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐ | N/A |
| **执行速度** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | N/A |
| **测试支持** | ⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐ | N/A |
| **团队协作** | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | N/A |
| **安装方式** | npm/npx | npm | uv/pip | Plugin | Plugin |
