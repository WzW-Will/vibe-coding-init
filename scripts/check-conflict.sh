#!/usr/bin/env bash
# check-conflict.sh — PostToolUse hook 方法论冲突检测
# 检测用户是否在同一项目中初始化了冲突的方法论

set -euo pipefail

# 从 stdin 读取 hook 输入 (JSON)
INPUT=$(cat)

# 提取 Bash 命令内容
TOOL_INPUT=$(echo "$INPUT" | grep -o '"command"[[:space:]]*:[[:space:]]*"[^"]*"' 2>/dev/null | head -1 | sed 's/"command"[[:space:]]*:[[:space:]]*"//;s/"$//' || true)

if [[ -z "$TOOL_INPUT" ]]; then
  exit 0
fi

# ─── GSD + Specify CLI 冲突检测 ───

# 用户正在初始化 GSD，但项目已有 Specify CLI 产物
if echo "$TOOL_INPUT" | grep -q "get-shit-done-cc" 2>/dev/null; then
  if [[ -d ".specify" ]]; then
    echo "" >&2
    echo "⚠️  方法论冲突警告：检测到 .specify/ 目录（Specify CLI）" >&2
    echo "   GSD 和 Specify CLI 都会生成项目文档，同时使用容易产生冲突。" >&2
    echo "   建议：选择其中一个方法论，或先用 Specify CLI 理清需求，再切换到 GSD 执行。" >&2
    echo "" >&2
  fi
fi

# 用户正在初始化 Specify CLI，但项目已有 GSD 产物
if echo "$TOOL_INPUT" | grep -q "specify init" 2>/dev/null; then
  if [[ -d ".planning" ]] || { [[ -f "PROJECT.md" ]] && [[ -f "REQUIREMENTS.md" ]]; }; then
    echo "" >&2
    echo "⚠️  方法论冲突警告：检测到 GSD 产物（.planning/ 或 PROJECT.md）" >&2
    echo "   GSD 和 Specify CLI 都会生成项目文档，同时使用容易产生冲突。" >&2
    echo "   建议：选择其中一个方法论，不要混用。" >&2
    echo "" >&2
  fi
fi

# 用户在新项目中使用 OpenSpec（无代码可分析）
if echo "$TOOL_INPUT" | grep -q "openspec init" 2>/dev/null; then
  file_count=$(find . -maxdepth 2 \
    -not -path './.git/*' \
    -not -path './node_modules/*' \
    -not -path './.vibe/*' \
    -type f \( -name "*.js" -o -name "*.ts" -o -name "*.py" -o -name "*.go" -o -name "*.rs" -o -name "*.java" -o -name "*.rb" -o -name "*.php" \) \
    2>/dev/null | wc -l | tr -d ' ')
  if [[ "$file_count" -lt 3 ]]; then
    echo "" >&2
    echo "⚠️  提示：当前项目源码文件较少（${file_count} 个）" >&2
    echo "   OpenSpec 适合已有项目（从代码逆向生成规格），新项目建议使用 Specify CLI 或 GSD。" >&2
    echo "" >&2
  fi
fi

exit 0
