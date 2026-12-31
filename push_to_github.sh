#!/usr/bin/env bash
# 把 news-title-classifier 推送到张琦娅新建的空仓库
# 用法：./push_to_github.sh https://github.com/你的用户名/news-title-classifier.git
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "用法: $0 https://github.com/你的用户名/news-title-classifier.git" >&2
  exit 1
fi

REMOTE_URL="$1"

cd "$(dirname "$0")"

if [ ! -d .git ]; then
  git init
fi

git branch -M main
git add -A

if git diff --cached --quiet; then
  echo "没有需要提交的改动，跳过 commit。"
else
  git commit -m "按张琦娅规范初始化 news-title-classifier 协作仓库"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE_URL"
else
  git remote add origin "$REMOTE_URL"
fi

echo "推送到 $REMOTE_URL (main) ..."
git push -u origin main

echo "完成。若提示 Authentication failed，请用 GitHub Personal Access Token 作为密码，或登录 GitHub Desktop 后再推。"
