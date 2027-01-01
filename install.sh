#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.gemini/config/plugins/my-stock-picker"

echo "正在安装专属选股技能：低位科技困境反转选股法 (my-stock-picker)"
echo "目标目录: $TARGET"

mkdir -p "$TARGET/rules" "$TARGET/skills/my-stock-picker"
cp -f "$SCRIPT_DIR/plugin.json" "$TARGET/plugin.json"
cp -f "$SCRIPT_DIR/README.md" "$TARGET/README.md"
cp -f "$SCRIPT_DIR/rules/AGENTS.md" "$TARGET/rules/AGENTS.md"
cp -f "$SCRIPT_DIR/skills/my-stock-picker/SKILL.md" "$TARGET/skills/my-stock-picker/SKILL.md"

echo "[成功] 安装完成！打开 Antigravity 即可自动生效。"
