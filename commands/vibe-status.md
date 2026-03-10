# /vibe-status — 查看安装状态

## Description
Check the installation status of all 5 methodology tools, detect methodology traces in the current project, and show system environment information.

## Instructions

You are executing the `/vibe-status` command. Follow these steps:

### Step 1: Run the status check script

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/check-status.sh
```

### Step 2: Summarize in Chinese

Based on the script output, provide a concise Chinese summary:

1. **系统环境**: Confirm Node.js, Python, uv, pip availability
2. **工具安装状态**: List which tools are installed vs missing
3. **项目痕迹**: Note any methodology files/directories detected
4. **建议**: If any tools are missing, suggest running `/vibe-coding-init:vibe-init` to install them

Keep the summary brief — the script output already provides detailed information.
