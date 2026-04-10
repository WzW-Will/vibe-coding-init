#!/usr/bin/env bash
# detect-context.sh — SessionStart 智能检测脚本
# 检测项目上下文，输出中文推荐（stdout 注入 Claude 上下文）
# 如果 .vibe/state.md 存在，走恢复路径；否则走冷启动检测

set -euo pipefail

# ─── 检查是否有上次会话状态 ───
VIBE_DIR=".vibe"
if [[ -f "${VIBE_DIR}/state.md" ]]; then
  # 走恢复路径
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  bash "${SCRIPT_DIR}/resume-context.sh"
  exit 0
fi

# ─── 冷启动：检测已安装的方法论 ───

detected=()

# GSD: .planning/ 目录 或 PROJECT.md + REQUIREMENTS.md
if [[ -d ".planning" ]] || { [[ -f "PROJECT.md" ]] && [[ -f "REQUIREMENTS.md" ]]; }; then
  detected+=("gsd")
fi

# Planning with Files: task_plan.md / findings.md / progress.md
if [[ -f "task_plan.md" ]] || [[ -f "findings.md" ]] || [[ -f "progress.md" ]]; then
  detected+=("planning")
fi

# OpenSpec: openspec/ 或 .openspec/ 目录
if [[ -d "openspec" ]] || [[ -d ".openspec" ]]; then
  detected+=("openspec")
fi

# Specify CLI: .specify/ 目录
if [[ -d ".specify" ]]; then
  detected+=("speckit")
fi

# Superpowers: 全局配置
if [[ -d "${HOME}/.config/superpowers" ]] 2>/dev/null; then
  detected+=("superpowers")
fi

# ─── 检测项目特征 ───

is_git=false
commit_count=0
has_tests=false
file_count=0

if git rev-parse --is-inside-work-tree &>/dev/null; then
  is_git=true
  commit_count=$(git rev-list --count HEAD 2>/dev/null || echo 0)
fi

if [[ -d "tests" ]] || [[ -d "test" ]] || [[ -d "__tests__" ]] || [[ -d "spec" ]]; then
  has_tests=true
fi

# 统计源码文件数量（排除 node_modules、.git 等）
file_count=$(find . -maxdepth 3 \
  -not -path './.git/*' \
  -not -path './node_modules/*' \
  -not -path './__pycache__/*' \
  -not -path './.venv/*' \
  -not -path './venv/*' \
  -not -path './dist/*' \
  -not -path './build/*' \
  -type f 2>/dev/null | wc -l | tr -d ' ')

# ─── 输出推荐 ───

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🧭 Vibe Coding Init — 智能方法论推荐"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# 情况 1：检测到已有方法论
if [[ ${#detected[@]} -gt 0 ]]; then
  echo ""
  echo "📌 检测到当前项目已在使用以下方法论："
  for method in "${detected[@]}"; do
    case "$method" in
      gsd)
        echo "   ✅ GSD (Get Shit Done) — 发现 .planning/ 或 PROJECT.md"
        echo "      → 继续使用: 直接告诉 Claude 你的下一个任务"
        ;;
      planning)
        echo "   ✅ Planning with Files — 发现 task_plan.md / findings.md"
        echo "      → 继续使用: Claude 会自动读取计划文件并继续"
        ;;
      openspec)
        echo "   ✅ OpenSpec — 发现 openspec/ 目录"
        echo "      → 继续使用: openspec evolve 或 openspec verify"
        ;;
      speckit)
        echo "   ✅ Specify CLI — 发现 .specify/ 目录"
        echo "      → 继续使用: specify status 查看进度"
        ;;
      superpowers)
        echo "   ✅ Superpowers — 发现全局配置"
        echo "      → 继续使用: /superpowers 命令"
        ;;
    esac
  done
  echo ""
  echo "💡 输入 /vibe-coding-init:vibe-status 查看完整安装状态"

# 情况 2：新项目（无 git 或 commit < 10）
elif [[ "$is_git" == "false" ]] || [[ "$commit_count" -lt 10 ]]; then
  echo ""
  echo "🆕 检测到这是一个新项目（commits: ${commit_count}, 文件数: ${file_count}）"
  echo ""
  echo "📋 推荐方法论："
  echo "   1️⃣  Specify CLI — 最适合从零开始，交互式需求分析 → 自动生成规格文档"
  echo "      → 启动: specify init"
  echo "   2️⃣  GSD — 简单直接，适合快速出活"
  echo "      → 启动: npx get-shit-done-cc --claude"
  echo ""
  echo "💡 不确定选哪个？输入 /vibe-coding-init:vibe-guide 获取交互式引导"

# 情况 3：已有项目（有 git 历史）
elif [[ "$commit_count" -ge 10 ]]; then
  echo ""
  echo "📂 检测到这是一个已有项目（commits: ${commit_count}, 文件数: ${file_count}, 测试: ${has_tests}）"
  echo ""
  echo "📋 推荐方法论："
  if [[ "$has_tests" == "true" ]]; then
    echo "   1️⃣  OpenSpec — 最适合已有项目，从代码反向生成规格文档"
    echo "      → 启动: openspec init"
    echo "   2️⃣  Planning with Files — 轻量级任务管理，用文件跟踪进度"
    echo "      → 启动: 告诉 Claude 你的任务，它会自动创建计划文件"
  else
    echo "   1️⃣  Planning with Files — 轻量级任务管理，先建立开发流程"
    echo "      → 启动: 告诉 Claude 你的任务，它会自动创建计划文件"
    echo "   2️⃣  OpenSpec — 从代码反向生成规格文档并补充测试"
    echo "      → 启动: openspec init"
  fi
  echo ""
  echo "💡 不确定选哪个？输入 /vibe-coding-init:vibe-guide 获取交互式引导"

# 情况 4：通用（空目录等）
else
  echo ""
  echo "📋 快速选择方法论："
  echo "   1️⃣  Specify CLI   — 从零开始，交互式需求分析"
  echo "   2️⃣  GSD           — 简单直接，快速出活"
  echo "   3️⃣  OpenSpec      — 已有项目，代码 → 规格文档"
  echo "   4️⃣  Planning      — 轻量任务管理"
  echo "   5️⃣  Superpowers   — 增强 Claude 全局能力"
  echo ""
  echo "💡 输入 /vibe-coding-init:vibe-guide 获取交互式引导"
  echo "💡 输入 /vibe-coding-init:vibe-init 一键安装全部工具"
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
