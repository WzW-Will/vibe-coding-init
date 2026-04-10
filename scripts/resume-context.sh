#!/usr/bin/env bash
# resume-context.sh — 从 .vibe/ 恢复会话上下文
# 由 SessionStart hook 调用（当检测到 .vibe/state.md 存在时）

set -euo pipefail

VIBE_DIR=".vibe"

# 检查 .vibe/ 是否存在
if [[ ! -f "${VIBE_DIR}/state.md" ]]; then
  echo "⚠️ 未找到 .vibe/state.md，无法恢复会话"
  exit 0
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔄 Vibe Coding Init — 恢复上次会话"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# 输出上次保存的状态
echo ""
cat "${VIBE_DIR}/state.md"

# 输出最近的决策（如果有内容）
if [[ -f "${VIBE_DIR}/decisions.md" ]]; then
  # 统计非注释、非空行数
  content_lines=$(grep -v '^#\|^$\|^---\|^<!--' "${VIBE_DIR}/decisions.md" 2>/dev/null | wc -l | tr -d ' ')
  if [[ "$content_lines" -gt 0 ]]; then
    echo ""
    echo "📌 上次会话的关键决策："
    # 输出最近 3 条决策记录
    grep -A 3 '^### ' "${VIBE_DIR}/decisions.md" 2>/dev/null | tail -12
  fi
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "💡 上次会话已恢复。你可以继续之前的工作。"
echo "   → /vibe-coding-init:vibe-save  手动保存当前状态"
echo "   → /vibe-coding-init:vibe-status 查看完整安装状态"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
