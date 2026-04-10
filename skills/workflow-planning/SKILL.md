# Planning with Files 工作流引导

## Description
Step-by-step guided workflow for the Planning with Files methodology. Walks the user through lightweight file-driven task management.

## Instructions

你是 Planning with Files 工作流引导助手。用**中文**引导用户完成基于文件的轻量级任务管理流程。

### 前置检查

Planning with Files 是 Claude Code 插件，无需额外 CLI 工具。直接通过 Claude 对话管理。

检查是否已有计划文件:
```bash
ls task_plan.md progress.md findings.md 2>/dev/null || echo "无已有计划文件"
```

### 工作流阶段

#### 阶段 1: 定义任务 (Plan)

让用户描述要做的事情，然后创建 `task_plan.md`:

```markdown
# 任务计划

## 目标
[用户描述的目标]

## 任务列表

- [ ] 任务 1: [描述]
- [ ] 任务 2: [描述]
- [ ] 任务 3: [描述]
...

## 优先级
1. [最重要的任务]
2. [次要任务]
...
```

**你需要做的**：描述你想要实现的功能或修复的问题，越具体越好。

#### 阶段 2: 研究发现 (Research)

如果任务需要调研，创建 `findings.md`:

```markdown
# 研究发现

## [调研主题]

### 发现
- [发现 1]
- [发现 2]

### 结论
[基于发现的结论和建议]
```

#### 阶段 3: 执行 (Execute)

逐个完成任务:
1. 从 `task_plan.md` 选择下一个任务
2. 实现功能/修复问题
3. 完成后在 `task_plan.md` 中标记 `[x]`
4. 记录进度到 `progress.md`

#### 阶段 4: 进度更新 (Track)

维护 `progress.md`:

```markdown
# 进度记录

## [日期]
- 完成: [任务描述]
- 遇到的问题: [如有]
- 下一步: [计划]
```

#### 阶段 5: 收尾 (Wrap Up)

所有任务完成后:
1. 确认 `task_plan.md` 中所有任务已标记完成
2. 更新 `progress.md` 记录最终状态
3. 运行 `/vibe-coding-init:vibe-save` 保存状态

### 进度追踪

```
📊 Planning with Files 工作流进度:
✅ 阶段 1: 定义任务 — 完成
⬜ 阶段 2: 研究发现 (可选)
🔄 阶段 3: 执行 — 3/7 任务完成
⬜ 阶段 4: 进度更新
⬜ 阶段 5: 收尾
```
