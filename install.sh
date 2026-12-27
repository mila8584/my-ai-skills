#!/usr/bin/env bash
set -euo pipefail

TARGET="claude"
WITH_RULES=0
ONLY_SKILLS=()

usage() {
  cat <<'EOF'
用法：./install.sh [--target claude|antigravity|agents|all] [--with-rules] [--only skill1,skill2]

選項：
  --target      安裝目標（預設：claude）
                  claude       -> ~/.claude/skills/
                  antigravity  -> ~/.gemini/config/skills/
                  agents       -> ~/.agents/skills/
                  all          -> 以上全部
  --with-rules  一併安裝自動觸發的技能路由規則（若已有舊檔會自動備份）
  --only        只安裝指定的 skills（逗號分隔）
  -h, --help    顯示這段說明
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="$2"
      shift 2
      ;;
    --with-rules)
      WITH_RULES=1
      shift
      ;;
    --only)
      IFS=',' read -r -a ONLY_SKILLS <<< "$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "未知參數：$1" >&2
      usage
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
RULES_SRC="$SCRIPT_DIR/rules"

install_to() {
  local name="$1"
  local skills_dest="$2"
  local rule_dest="$3"
  local rule_src="$4"

  echo ""
  echo "==> 安裝至 $name：$skills_dest"
  mkdir -p "$skills_dest"

  local count=0
  if [[ ${#ONLY_SKILLS[@]} -gt 0 ]]; then
    for s in "${ONLY_SKILLS[@]}"; do
      if [[ -d "$SKILLS_SRC/$s" ]]; then
        rm -rf "${skills_dest:?}/$s"
        cp -R "$SKILLS_SRC/$s" "$skills_dest/$s"
        count=$((count + 1))
      else
        echo "    [警告] 找不到 skill：$s" >&2
      fi
    done
  else
    for dir in "$SKILLS_SRC"/*/; do
      local s
      s="$(basename "$dir")"
      rm -rf "${skills_dest:?}/$s"
      cp -R "$dir" "$skills_dest/$s"
      count=$((count + 1))
    done
  fi
  echo "    已安裝 $count 個 skills。"

  if [[ $WITH_RULES -eq 1 ]]; then
    mkdir -p "$(dirname "$rule_dest")"
    if [[ -f "$rule_dest" ]]; then
      local backup="${rule_dest}.bak.$(date +%Y%m%d%H%M%S)"
      cp "$rule_dest" "$backup"
      echo "    已備份原本的規則檔至：$backup"
    fi
    cp "$rule_src" "$rule_dest"
    echo "    已安裝路由規則至：$rule_dest"
  fi
}

case "$TARGET" in
  claude)
    install_to "Claude Code" "$HOME/.claude/skills" "$HOME/.claude/CLAUDE.md" "$RULES_SRC/CLAUDE.md"
    ;;
  antigravity)
    install_to "Antigravity / Gemini" "$HOME/.gemini/config/skills" "$HOME/.gemini/config/AGENTS.md" "$RULES_SRC/AGENTS.md"
    ;;
  agents)
    install_to "Generic Agents (~/.agents)" "$HOME/.agents/skills" "$HOME/.agents/AGENTS.md" "$RULES_SRC/AGENTS.md"
    ;;
  all)
    install_to "Claude Code" "$HOME/.claude/skills" "$HOME/.claude/CLAUDE.md" "$RULES_SRC/CLAUDE.md"
    install_to "Antigravity / Gemini" "$HOME/.gemini/config/skills" "$HOME/.gemini/config/AGENTS.md" "$RULES_SRC/AGENTS.md"
    install_to "Generic Agents (~/.agents)" "$HOME/.agents/skills" "$HOME/.agents/AGENTS.md" "$RULES_SRC/AGENTS.md"
    ;;
  *)
    echo "無效的 --target：$TARGET（可用值：claude, antigravity, agents, all）" >&2
    exit 1
    ;;
esac

echo ""
echo "完成！請重新啟動你的 AI 工具讓新 skills 生效。"
