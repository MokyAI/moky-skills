#!/usr/bin/env sh
# 安装全部 Moky 技能 / install all Moky skills
#   sh install.sh                       # 默认装到 ~/.claude/skills（Claude Code）
#   sh install.sh /path/to/skills       # 其他 AI 助手：传它的 skills 目录
set -e
DIR="${1:-$HOME/.claude/skills}"
mkdir -p "$DIR"
for r in moky-build-ai-games:moky-build moky-deploy-ai-games-free:moky-deploy moky-release-ai-games-free:moky-release moky-manage-my-games:moky-manage moky-find-ai-games:moky-find; do
  repo="${r%%:*}"; name="${r##*:}"
  if [ -d "$DIR/$name/.git" ]; then git -C "$DIR/$name" pull -q --ff-only; else git clone -q --depth 1 "https://github.com/MokyAI/$repo.git" "$DIR/$name"; fi
  echo "ok  $name  ->  $DIR/$name"
done
