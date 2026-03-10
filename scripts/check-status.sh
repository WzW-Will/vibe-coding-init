#!/usr/bin/env bash
# check-status.sh — 检查全部方法论工具的安装状态和项目痕迹

set -euo pipefail

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 Vibe Coding Init — 安装状态检查"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# ─── 系统环境 ───
echo ""
echo "🖥  系统环境："

if command -v node &>/dev/null; then
  echo "   Node.js:  $(node --version)"
else
  echo "   Node.js:  ❌ 未安装"
fi

if command -v npm &>/dev/null; then
  echo "   npm:      $(npm --version)"
else
  echo "   npm:      ❌ 未安装"
fi

if command -v npx &>/dev/null; then
  echo "   npx:      ✅ 可用"
else
  echo "   npx:      ❌ 未安装"
fi

if command -v python3 &>/dev/null; then
  echo "   Python:   $(python3 --version 2>&1)"
elif command -v python &>/dev/null; then
  echo "   Python:   $(python --version 2>&1)"
else
  echo "   Python:   ❌ 未安装"
fi

if command -v uv &>/dev/null; then
  echo "   uv:       $(uv --version 2>&1)"
else
  echo "   uv:       ❌ 未安装"
fi

if command -v pip3 &>/dev/null; then
  echo "   pip:      $(pip3 --version 2>&1 | head -1)"
elif command -v pip &>/dev/null; then
  echo "   pip:      $(pip --version 2>&1 | head -1)"
else
  echo "   pip:      ❌ 未安装"
fi

# ─── CLI 工具安装状态 ───
echo ""
echo "🔧 CLI 工具安装状态："

# GSD
if npm list -g get-shit-done-cc &>/dev/null 2>&1; then
  echo "   GSD (get-shit-done-cc):  ✅ 已安装"
elif command -v gsd &>/dev/null; then
  echo "   GSD (get-shit-done-cc):  ✅ 已安装"
else
  echo "   GSD (get-shit-done-cc):  ❌ 未安装"
fi

# OpenSpec
if npm list -g @fission-ai/openspec &>/dev/null 2>&1; then
  echo "   OpenSpec:                ✅ 已安装"
elif command -v openspec &>/dev/null; then
  echo "   OpenSpec:                ✅ 已安装"
else
  echo "   OpenSpec:                ❌ 未安装"
fi

# Spec Kit
if command -v specify &>/dev/null; then
  echo "   Spec Kit (specify-cli):  ✅ 已安装"
else
  echo "   Spec Kit (specify-cli):  ❌ 未安装"
fi

# ─── 插件安装状态 ───
echo ""
echo "🔌 Claude Code 插件状态："

if [[ -d "${HOME}/.config/superpowers" ]] || ls "${HOME}/.claude/plugins/cache/"*"superpowers"* &>/dev/null 2>&1; then
  echo "   Superpowers:             ✅ 已安装"
else
  echo "   Superpowers:             ❌ 未安装"
fi

if ls "${HOME}/.claude/plugins/cache/"*"planning"* &>/dev/null 2>&1; then
  echo "   Planning with Files:     ✅ 已安装"
else
  echo "   Planning with Files:     ❌ 未安装 (或无法检测)"
fi

# ─── 项目方法论痕迹 ───
echo ""
echo "📂 当前项目方法论痕迹："

found_any=false

if [[ -d ".planning" ]]; then
  echo "   📁 .planning/           → GSD"
  found_any=true
fi
if [[ -f "PROJECT.md" ]]; then
  echo "   📄 PROJECT.md           → GSD"
  found_any=true
fi
if [[ -f "REQUIREMENTS.md" ]]; then
  echo "   📄 REQUIREMENTS.md      → GSD"
  found_any=true
fi
if [[ -f "task_plan.md" ]]; then
  echo "   📄 task_plan.md         → Planning with Files"
  found_any=true
fi
if [[ -f "findings.md" ]]; then
  echo "   📄 findings.md          → Planning with Files"
  found_any=true
fi
if [[ -f "progress.md" ]]; then
  echo "   📄 progress.md          → Planning with Files"
  found_any=true
fi
if [[ -d "openspec" ]]; then
  echo "   📁 openspec/            → OpenSpec"
  found_any=true
fi
if [[ -d ".openspec" ]]; then
  echo "   📁 .openspec/           → OpenSpec"
  found_any=true
fi
if [[ -d ".specify" ]]; then
  echo "   📁 .specify/            → Spec Kit"
  found_any=true
fi

if [[ "$found_any" == "false" ]]; then
  echo "   (无) 当前目录未检测到方法论痕迹"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "💡 使用 /vibe-coding-init:vibe-init 安装缺失的工具"
echo "💡 使用 /vibe-coding-init:vibe-guide 获取方法论推荐"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
