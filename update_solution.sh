#!/bin/bash
#
# 解き終わったら使う。解答と problem_list.md をコミットして push する。
#
# 使い方: ./update_solution.sh 242

set -e
cd "$(dirname "$0")"

NUMBER=$1

if ! [[ "$NUMBER" =~ ^[0-9]+$ ]]; then
  echo "使い方: ./update_solution.sh <問題番号>"
  exit 1
fi

DIR=""
for d in problems/"${NUMBER}"_*/; do
  if [ -d "$d" ]; then DIR="${d%/}"; break; fi
done

if [ -z "$DIR" ]; then
  echo "❌ ${NUMBER} のフォルダが見つかりません。先に ./create_leetcode_problem.sh ${NUMBER} を実行してください。"
  exit 1
fi

git add "$DIR" tags problem_list.md

if git diff --cached --quiet; then
  echo "新しくコミットする変更はありません。"
else
  git commit -m "Solve ${NUMBER}"
fi
git pull --rebase --autostash
git push

echo "✅ ${NUMBER} を push しました"
