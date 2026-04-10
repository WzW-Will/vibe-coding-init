#!/usr/bin/env bash
# check-status.sh — 检查全部方法论工具的安装状态、版本、冲突和项目痕迹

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

# ─── CLI 工具安装状态（含版本） ───
echo ""
echo "🔧 CLI 工具安装状态："

# GSD
if npm list -g get-shit-done-cc &>/dev/null 2>&1; then
  gsd_ver=$(npm list -g get-shit-done-cc 2>/dev/null | grep get-shit-done-cc | sed 's/.*@//' | tr -d ' ' || echo "?")
  echo "   GSD (get-shit-done-cc):  ✅ v${gsd_ver}"
elif command -v gsd &>/dev/null; then
  echo "   GSD (get-shit-done-cc):  ✅ 已安装"
else
  echo "   GSD (get-shit-done-cc):  ❌ 未安装"
fi

# OpenSpec
if npm list -g @fission-ai/openspec &>/dev/null 2>&1; then
  os_ver=$(npm list -g @fission-ai/openspec 2>/dev/null | grep openspec | sed 's/.*@//' | tr -d ' ' || echo "?")
  echo "   OpenSpec:                ✅ v${os_ver}"
elif command -v openspec &>/dev/null; then
  echo "   OpenSpec:                ✅ 已安装"
else
  echo "   OpenSpec:                ❌ 未安装"
fi

# Specify CLI (formerly Spec Kit)
if command -v specify &>/dev/null; then
  sk_ver=$(specify --version 2>/dev/null || echo "?")
  echo "   Specify CLI:             ✅ ${sk_ver}"
else
  echo "   Specify CLI:             ❌ 未安装"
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
active_methods=()

if [[ -d ".planning" ]]; then
  echo "   📁 .planning/           → GSD"
  found_any=true
  active_methods+=("GSD")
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
  active_methods+=("Planning")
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
  active_methods+=("OpenSpec")
fi
if [[ -d ".openspec" ]]; then
  echo "   📁 .openspec/           → OpenSpec"
  found_any=true
  active_methods+=("OpenSpec")
fi
if [[ -d ".specify" ]]; then
  echo "   📁 .specify/            → Specify CLI"
  found_any=true
  active_methods+=("SpecifyCLI")
fi

if [[ "$found_any" == "false" ]]; then
  echo "   (无) 当前目录未检测到方法论痕迹"
fi

# ─── 冲突检测 ───

has_conflict=false

# GSD + Specify CLI 冲突
if [[ -d ".planning" || ( -f "PROJECT.md" && -f "REQUIREMENTS.md" ) ]] && [[ -d ".specify" ]]; then
  has_conflict=true
  echo ""
  echo "⚠️  方法论冲突检测："
  echo "   ❌ GSD + Specify CLI 同时存在 — 两者都生成项目文档，容易冲突"
  echo "      建议: 选择其中一个方法论继续使用"
fi

# OpenSpec 在无代码项目中
if [[ -d "openspec" ]] || [[ -d ".openspec" ]]; then
  src_count=$(find . -maxdepth 2 -type f \( -name "*.js" -o -name "*.ts" -o -name "*.py" -o -name "*.go" -o -name "*.java" \) -not -path './openspec/*' -not -path './.openspec/*' 2>/dev/null | wc -l | tr -d ' ')
  if [[ "$src_count" -lt 3 ]]; then
    has_conflict=true
    if [[ "$(echo "$has_conflict" | head -c 4)" != "true" ]]; then
      echo ""
      echo "⚠️  方法论冲突检测："
    fi
    echo "   ⚠️  OpenSpec 在低代码量项目中 (${src_count} 个源码文件) — OpenSpec 适合已有项目"
  fi
fi

if [[ "$has_conflict" == "false" ]] && [[ "$found_any" == "true" ]]; then
  echo ""
  echo "✅ 无方法论冲突"
fi

# ─── .vibe/ 会话状态 ───
echo ""
if [[ -f ".vibe/state.md" ]]; then
  echo "🔄 会话记忆状态："
  # 提取最后更新时间
  last_update=$(grep "最后更新:" ".vibe/state.md" 2>/dev/null | sed 's/.*最后更新: //' || echo "未知")
  echo "   📄 .vibe/state.md       — 最后保存: ${last_update}"
  if [[ -f ".vibe/decisions.md" ]]; then
    decision_count=$(grep -c '^### ' ".vibe/decisions.md" 2>/dev/null || echo "0")
    echo "   📄 .vibe/decisions.md   — ${decision_count} 条决策记录"
  fi
  if [[ -f ".vibe/history.md" ]]; then
    session_count=$(grep -c '^### ' ".vibe/history.md" 2>/dev/null || echo "0")
    echo "   📄 .vibe/history.md     — ${session_count} 次会话记录"
  fi
else
  echo "💡 会话记忆：未启用"
  echo "   运行 /vibe-coding-init:vibe-save 开始跟踪会话状态"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "💡 使用 /vibe-coding-init:vibe-init 安装缺失的工具"
echo "💡 使用 /vibe-coding-init:vibe-guide 获取方法论推荐"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
