#!/bin/sh
# 把当前工程同步到 GitHub（仓库 kimzhoua/pinshot-publish）
# 用法：publish/git_sync.sh "vX.Y.Z: 说明"
set -e
cd "$(dirname "$0")/.."
TOK=$(cat ../secrets/pinshot_github_token.txt)
MSG="${1:-同步工作副本}"
git add -A
git -c user.name="pinshot-sync" -c user.email="pinshot@local" commit -m "$MSG" || echo "（无改动，仅推送）"
git push "https://x-access-token:$TOK@github.com/kimzhoua/pinshot-publish.git" HEAD:main
