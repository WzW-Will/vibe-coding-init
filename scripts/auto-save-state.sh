#!/usr/bin/env bash
# auto-save-state.sh — Stop hook 轻量级自动保存
# 异步运行，仅在 .vibe/ 已存在时更新 state.md

set -euo pipefail

VIBE_DIR=".vibe"

# 仅在用户已初始化 .vibe/ 时才自动保存
# 避免在未使用会话记忆的项目中创建无用文件
if [[ ! -d "${VIBE_DIR}" ]]; then
  exit 0
fi

# 委托给完整的 save-context.sh（静默输出）
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "${SCRIPT_DIR}/save-context.sh" > /dev/null 2>&1
