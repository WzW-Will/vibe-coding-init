# /vibe-setup [methodology] — 生成项目 CLAUDE.md

## Description
Generate a project-level CLAUDE.md file tailored to the chosen methodology. Sets up persistent AI context for optimal Claude Code experience.

## Arguments
Optional: methodology name — one of `gsd`, `openspec`, `speckit`, `planning`

## Instructions

You are executing the `/vibe-setup` command. Your responses should be in **Chinese**.

### Step 1: Determine methodology

If no argument is provided:
1. Check `.vibe/state.md` for active methodology
2. Scan for methodology artifacts (`.planning/`, `.specify/`, `openspec/`, `task_plan.md`)
3. If none found, ask the user which methodology they're using

### Step 2: Read template

Read the appropriate template from:
```
${CLAUDE_PLUGIN_ROOT}/skills/claude-md-templates/SKILL.md
```

### Step 3: Generate CLAUDE.md

Create or update the project's `CLAUDE.md` file at the project root. The file should include:

1. **项目概述** — Brief project description (ask user if needed)
2. **开发方法论** — Which methodology is in use and key conventions
3. **文件结构约定** — Where methodology artifacts live
4. **常用命令** — Methodology-specific commands
5. **编码规范** — Any project-specific coding conventions

### Step 4: Initialize .vibe/ if needed

If `.vibe/` doesn't exist yet, run:
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/save-context.sh
```

### Step 5: Confirm

Tell the user:
- CLAUDE.md 已生成
- 下次 Claude Code 会自动读取此文件
- 可以根据需要编辑 CLAUDE.md 添加更多项目规范
