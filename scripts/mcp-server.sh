#!/usr/bin/env bash
# mcp-server.sh — 简易 MCP 工具，输出方法论状态 JSON
# 被 .mcp.json 引用，提供 get_methodology_state 工具

set -euo pipefail

# ─── 收集状态 ───

methods=()
if [[ -d ".planning" ]] || { [[ -f "PROJECT.md" ]] && [[ -f "REQUIREMENTS.md" ]]; }; then
  methods+=("gsd")
fi
if [[ -f "task_plan.md" ]] || [[ -f "findings.md" ]] || [[ -f "progress.md" ]]; then
  methods+=("planning")
fi
if [[ -d "openspec" ]] || [[ -d ".openspec" ]]; then
  methods+=("openspec")
fi
if [[ -d ".specify" ]]; then
  methods+=("specify-cli")
fi
if [[ -d "${HOME}/.config/superpowers" ]] 2>/dev/null; then
  methods+=("superpowers")
fi

has_vibe=false
last_save=""
if [[ -f ".vibe/state.md" ]]; then
  has_vibe=true
  last_save=$(grep "最后更新:" ".vibe/state.md" 2>/dev/null | sed 's/.*最后更新: //' || echo "unknown")
fi

is_git=false
commits=0
if git rev-parse --is-inside-work-tree &>/dev/null; then
  is_git=true
  commits=$(git rev-list --count HEAD 2>/dev/null || echo 0)
fi

# ─── 输出 JSON ───

methods_json="[]"
if [[ ${#methods[@]} -gt 0 ]]; then
  methods_json="[$(printf '"%s",' "${methods[@]}" | sed 's/,$/')]"
fi

cat << EOF
{
  "active_methodologies": ${methods_json},
  "session_memory": {
    "enabled": ${has_vibe},
    "last_save": "${last_save}"
  },
  "project": {
    "is_git": ${is_git},
    "commits": ${commits}
  }
}
EOF
