#!/usr/bin/env bash
# save-context.sh — 保存当前会话状态到 .vibe/ 目录
# 由 /vibe-save 命令或 Stop hook 调用

set -euo pipefail

VIBE_DIR=".vibe"

# ─── 创建 .vibe/ 目录 ───
mkdir -p "${VIBE_DIR}"

# ─── 检测当前方法论 ───

active_methods=()

if [[ -d ".planning" ]] || { [[ -f "PROJECT.md" ]] && [[ -f "REQUIREMENTS.md" ]]; }; then
  active_methods+=("gsd")
fi
if [[ -f "task_plan.md" ]] || [[ -f "findings.md" ]] || [[ -f "progress.md" ]]; then
  active_methods+=("planning")
fi
if [[ -d "openspec" ]] || [[ -d ".openspec" ]]; then
  active_methods+=("openspec")
fi
if [[ -d ".specify" ]]; then
  active_methods+=("speckit")
fi
if [[ -d "${HOME}/.config/superpowers" ]] 2>/dev/null; then
  active_methods+=("superpowers")
fi

# ─── 检测项目特征 ───

is_git=false
commit_count=0
branch_name=""
has_tests=false
file_count=0

if git rev-parse --is-inside-work-tree &>/dev/null; then
  is_git=true
  commit_count=$(git rev-list --count HEAD 2>/dev/null || echo 0)
  branch_name=$(git branch --show-current 2>/dev/null || echo "unknown")
fi

if [[ -d "tests" ]] || [[ -d "test" ]] || [[ -d "__tests__" ]] || [[ -d "spec" ]]; then
  has_tests=true
fi

file_count=$(find . -maxdepth 3 \
  -not -path './.git/*' \
  -not -path './node_modules/*' \
  -not -path './__pycache__/*' \
  -not -path './.venv/*' \
  -not -path './venv/*' \
  -not -path './dist/*' \
  -not -path './build/*' \
  -not -path './.vibe/*' \
  -type f 2>/dev/null | wc -l | tr -d ' ')

# ─── 写入 state.md ───

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

cat > "${VIBE_DIR}/state.md" << EOF
# Vibe Coding Init — 项目状态

> 最后更新: ${TIMESTAMP}

## 活跃方法论

$(if [[ ${#active_methods[@]} -gt 0 ]]; then
  for m in "${active_methods[@]}"; do
    case "$m" in
      gsd)       echo "- **GSD** — 发现 .planning/ 或 PROJECT.md" ;;
      planning)  echo "- **Planning with Files** — 发现 task_plan.md / findings.md / progress.md" ;;
      openspec)  echo "- **OpenSpec** — 发现 openspec/ 目录" ;;
      speckit)   echo "- **Specify CLI** — 发现 .specify/ 目录" ;;
      superpowers) echo "- **Superpowers** — 全局配置已启用" ;;
    esac
  done
else
  echo "- (无活跃方法论)"
fi)

## 项目信息

- Git: ${is_git}
- 分支: ${branch_name:-N/A}
- Commits: ${commit_count}
- 文件数: ${file_count}
- 测试目录: ${has_tests}

## 会话摘要

<!-- Claude 会在此处追加会话期间的关键信息 -->
EOF

# ─── 追加到 history.md ───

if [[ ! -f "${VIBE_DIR}/history.md" ]]; then
  cat > "${VIBE_DIR}/history.md" << 'EOF'
# Vibe Coding Init — 会话历史

每次会话保存时自动追加记录。

---
EOF
fi

cat >> "${VIBE_DIR}/history.md" << EOF

### ${TIMESTAMP}

- 活跃方法论: $(IFS=', '; echo "${active_methods[*]:-无}")
- 分支: ${branch_name:-N/A} | Commits: ${commit_count} | 文件数: ${file_count}
EOF

# ─── 初始化 decisions.md（仅首次） ───

if [[ ! -f "${VIBE_DIR}/decisions.md" ]]; then
  cat > "${VIBE_DIR}/decisions.md" << 'EOF'
# Vibe Coding Init — 关键决策记录

记录会话中做出的重要决策，便于跨会话追溯。

---

<!-- Claude 会在此处追加决策记录 -->
<!-- 格式: ### YYYY-MM-DD 决策标题 -->
<!-- - **决策**: 具体内容 -->
<!-- - **原因**: 为什么做这个决策 -->
EOF
fi

# ─── 输出结果 ───

echo ""
echo "✅ 会话状态已保存到 .vibe/"
echo "   📄 state.md      — 当前项目状态和方法论"
echo "   📄 history.md    — 会话历史记录"
echo "   📄 decisions.md  — 关键决策记录"
echo ""
