#!/usr/bin/env bash
# 免登录、免装 Git：macOS / Linux 一键在线下载/更新最新版《低位科技困境反转选股法》
set -euo pipefail

REPO="${1:-529919730-prog/my-stock-picker}"
BRANCH="${2:-main}"
BASE_URL="https://raw.githubusercontent.com/$REPO/$BRANCH"
TARGET="$HOME/.gemini/config/plugins/my-stock-picker"

FILES=(
  "LICENSE"
  ".gitignore"
  "plugin.json"
  "README.md"
  "rules/AGENTS.md"
  "skills/my-stock-picker/SKILL.md"
  "install.bat"
  "install.sh"
  "install-online.sh"
  "update.bat"
  "push.bat"
  "sync-from-github.ps1"
  "sync-to-github.ps1"
)

echo "正在免登录拉取最新版《低位科技困境反转选股法》($REPO @ $BRANCH)..."
for rel in "${FILES[@]}"; do
  dest="$TARGET/$rel"
  mkdir -p "$(dirname "$dest")"
  curl -fsSL "$BASE_URL/$rel" -o "$dest"
  echo "  [已更新] $rel"
done

echo "✅ 同步完成！已安装到 $TARGET，打开 Antigravity 即可生效。"
