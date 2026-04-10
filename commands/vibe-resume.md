# /vibe-resume — 恢复上次会话状态

## Description
Resume the previous session by loading context from `.vibe/` directory. Shows active methodologies, project info, recent decisions, and session history.

## Instructions

You are executing the `/vibe-resume` command. Follow these steps:

### Step 1: Run the resume script

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/resume-context.sh
```

### Step 2: Read additional context

If `.vibe/state.md` exists, read it for the session summary and any additional context that was saved.

If `.vibe/decisions.md` exists and has content, read it to understand past decisions.

### Step 3: Summarize in Chinese

Provide a brief Chinese summary of:
- 上次会话使用的方法论
- 项目当前状态
- 上次会话的关键决策和进展
- 建议的下一步操作

### Step 4: Offer guidance

Based on the restored context, proactively suggest what the user might want to do next. Be specific based on the active methodology:
- GSD: "可以继续执行 .planning/ 中的下一个任务"
- OpenSpec: "可以运行 openspec evolve 更新规格"
- Specify CLI: "可以运行 specify status 查看进度"
- Planning with Files: "可以查看 task_plan.md 继续未完成的任务"
