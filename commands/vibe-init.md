# /vibe-init — 一键安装全部方法论工具

## Description
Install all 5 development methodology tools (GSD, OpenSpec, Specify CLI, Superpowers, Planning with Files) with a single command. Supports `--skip-plugins` to skip Claude Code plugin installations.

## Instructions

You are executing the `/vibe-init` command for the user. Follow these steps:

### Step 1: Run the install script

Run the installation script to install CLI tools:

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/install-all.sh $ARGUMENTS
```

### Step 2: Report results

After the script completes, summarize the results in Chinese:
- 哪些工具安装成功
- 哪些工具已经存在被跳过
- 哪些工具安装失败及原因

### Step 3: Plugin installation guidance

If the script indicates that Superpowers or Planning with Files need manual plugin installation, guide the user:

1. **Superpowers**: Tell the user to run `/plugin` in Claude Code, search for "superpowers", and install it.
2. **Planning with Files**: Tell the user to run `/plugin` in Claude Code, search for "planning-with-files", and install it.

### Step 4: Next steps

Suggest the user run `/vibe-coding-init:vibe-guide` to choose a methodology, or `/vibe-coding-init:vibe-status` to verify everything is installed correctly.

## Arguments
- `--skip-plugins`: Skip plugin-based tool installations (Superpowers, Planning with Files). Only install CLI tools (GSD, OpenSpec, Specify CLI).
