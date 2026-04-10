# /vibe-save — 保存当前会话状态

## Description
Save the current session state to `.vibe/` directory for cross-session persistence. Records active methodologies, project info, and session history.

## Instructions

You are executing the `/vibe-save` command. Follow these steps:

### Step 1: Run the save script

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/save-context.sh
```

### Step 2: Update decisions (optional)

If the user has made any significant decisions during this session (e.g., chose a methodology, made architectural decisions, resolved important issues), append them to `.vibe/decisions.md` in this format:

```markdown
### YYYY-MM-DD 决策标题

- **决策**: 具体内容
- **原因**: 为什么做这个决策
```

### Step 3: Update session summary

If useful context was discussed during this session, update the `## 会话摘要` section in `.vibe/state.md` with a brief summary (2-3 sentences) of what was accomplished or discussed.

### Step 4: Confirm in Chinese

Summarize what was saved:
- 当前使用的方法论
- 项目状态
- 是否记录了新的决策
