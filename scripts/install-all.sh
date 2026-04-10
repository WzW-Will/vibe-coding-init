#!/usr/bin/env bash
# install-all.sh — 一键安装 5 大方法论工具
# 用法: bash install-all.sh [--skip-plugins]

set -euo pipefail

SKIP_PLUGINS=false
for arg in "$@"; do
  case "$arg" in
    --skip-plugins) SKIP_PLUGINS=true ;;
  esac
done

SUCCESS=()
SKIPPED=()
FAILED=()
PLUGIN_INSTRUCTIONS=()

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📦 Vibe Coding Init — 一键安装全部方法论工具"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# ─── 工具 1: GSD (Get Shit Done) ───
echo "▸ [1/5] GSD (Get Shit Done)"
if command -v npx &>/dev/null; then
  # 检查是否已全局安装
  if npm list -g get-shit-done-cc &>/dev/null 2>&1; then
    echo "  ⏭  已安装，跳过"
    SKIPPED+=("GSD")
  else
    echo "  ⏳ 安装中: npx get-shit-done-cc@latest --claude --global"
    if npx get-shit-done-cc@latest --claude --global 2>&1; then
      echo "  ✅ 安装成功"
      SUCCESS+=("GSD")
    else
      echo "  ❌ 安装失败，请手动运行: npx get-shit-done-cc@latest --claude --global"
      FAILED+=("GSD")
    fi
  fi
else
  echo "  ⚠️  需要 Node.js 和 npx"
  echo "     安装 Node.js: https://nodejs.org/"
  FAILED+=("GSD (缺少 Node.js)")
fi
echo ""

# ─── 工具 2: OpenSpec ───
echo "▸ [2/5] OpenSpec"
if command -v npm &>/dev/null; then
  if npm list -g @fission-ai/openspec &>/dev/null 2>&1; then
    echo "  ⏭  已安装，跳过"
    SKIPPED+=("OpenSpec")
  else
    echo "  ⏳ 安装中: npm install -g @fission-ai/openspec@latest"
    if npm install -g @fission-ai/openspec@latest 2>&1; then
      echo "  ✅ 安装成功"
      SUCCESS+=("OpenSpec")
    else
      echo "  ❌ 安装失败，请手动运行: npm install -g @fission-ai/openspec@latest"
      FAILED+=("OpenSpec")
    fi
  fi
else
  echo "  ⚠️  需要 Node.js 和 npm"
  echo "     安装 Node.js: https://nodejs.org/"
  FAILED+=("OpenSpec (缺少 Node.js)")
fi
echo ""

# ─── 工具 3: Specify CLI ───
echo "▸ [3/5] Specify CLI"
if command -v specify &>/dev/null; then
  echo "  ⏭  已安装，跳过"
  SKIPPED+=("Specify CLI")
elif command -v uv &>/dev/null; then
  echo "  ⏳ 安装中 (via uv): uv tool install specify-cli"
  if uv tool install specify-cli --from "git+https://github.com/nicholascpark/specify-cli.git" 2>&1; then
    echo "  ✅ 安装成功"
    SUCCESS+=("Specify CLI")
  else
    echo "  ❌ 安装失败，请手动运行: uv tool install specify-cli --from git+https://github.com/nicholascpark/specify-cli.git"
    FAILED+=("Specify CLI")
  fi
elif command -v pip &>/dev/null || command -v pip3 &>/dev/null; then
  PIP_CMD=$(command -v pip3 || command -v pip)
  echo "  ⏳ 安装中 (via pip): ${PIP_CMD} install specify-cli"
  if ${PIP_CMD} install "specify-cli @ git+https://github.com/nicholascpark/specify-cli.git" 2>&1; then
    echo "  ✅ 安装成功"
    SUCCESS+=("Specify CLI")
  else
    echo "  ❌ 安装失败"
    FAILED+=("Specify CLI")
  fi
else
  echo "  ⚠️  需要 Python (uv 或 pip)"
  echo "     推荐安装 uv: curl -LsSf https://astral.sh/uv/install.sh | sh"
  FAILED+=("Specify CLI (缺少 Python)")
fi
echo ""

# ─── 工具 4: Superpowers (Plugin) ───
echo "▸ [4/5] Superpowers"
if [[ "$SKIP_PLUGINS" == "true" ]]; then
  echo "  ⏭  跳过 (--skip-plugins)"
  SKIPPED+=("Superpowers")
else
  if [[ -d "${HOME}/.config/superpowers" ]] || [[ -d "${HOME}/.claude/plugins/cache/"*"superpowers"* ]] 2>/dev/null; then
    echo "  ⏭  已安装，跳过"
    SKIPPED+=("Superpowers")
  else
    echo "  📌 Superpowers 是 Claude Code 插件，需要通过 /plugin 命令安装"
    PLUGIN_INSTRUCTIONS+=("Superpowers: 请在 Claude Code 中运行 /plugin 搜索并安装 superpowers")
  fi
fi
echo ""

# ─── 工具 5: Planning with Files (Plugin) ───
echo "▸ [5/5] Planning with Files"
if [[ "$SKIP_PLUGINS" == "true" ]]; then
  echo "  ⏭  跳过 (--skip-plugins)"
  SKIPPED+=("Planning with Files")
else
  if [[ -d "${HOME}/.claude/plugins/cache/"*"planning"* ]] 2>/dev/null; then
    echo "  ⏭  已安装，跳过"
    SKIPPED+=("Planning with Files")
  else
    echo "  📌 Planning with Files 是 Claude Code 插件，需要通过 /plugin 命令安装"
    PLUGIN_INSTRUCTIONS+=("Planning with Files: 请在 Claude Code 中运行 /plugin 搜索并安装 planning-with-files")
  fi
fi
echo ""

# ─── 汇总 ───
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 安装结果汇总"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [[ ${#SUCCESS[@]} -gt 0 ]]; then
  echo "  ✅ 成功安装: ${SUCCESS[*]}"
fi
if [[ ${#SKIPPED[@]} -gt 0 ]]; then
  echo "  ⏭  已跳过:   ${SKIPPED[*]}"
fi
if [[ ${#FAILED[@]} -gt 0 ]]; then
  echo "  ❌ 安装失败: ${FAILED[*]}"
fi

if [[ ${#PLUGIN_INSTRUCTIONS[@]} -gt 0 ]]; then
  echo ""
  echo "📌 以下工具需要手动安装（Claude Code 插件）："
  for instruction in "${PLUGIN_INSTRUCTIONS[@]}"; do
    echo "   → ${instruction}"
  done
fi

echo ""
echo "💡 下一步："
echo "   → /vibe-coding-init:vibe-status  查看完整安装状态"
echo "   → /vibe-coding-init:vibe-guide   选择适合你的方法论"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
