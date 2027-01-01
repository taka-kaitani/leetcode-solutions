#!/bin/bash
#
# 問題を解き始めるときに使う。problems/<番号>_<タイトル>/solution.php を白紙で用意する。
#
# 使い方:
#   ./create_leetcode_problem.sh 242              # 解いたことのある問題、または problem_list.md にある問題
#   ./create_leetcode_problem.sh 217 "Contains Duplicate"   # どちらにもない問題はタイトルを付ける
#
#   ./create_leetcode_problem.sh --ts 242         # TypeScript で解くとき（solution.ts を用意する）
#
# すでに解答がある場合は白紙に戻す（前の解答は git の履歴に残る）。もう片方の言語の解答には触らない。

set -e
cd "$(dirname "$0")"

EXT=php
if [ "$1" = "--ts" ]; then EXT=ts; shift; fi

NUMBER=$1
TITLE=$2

if ! [[ "$NUMBER" =~ ^[0-9]+$ ]]; then
  echo "使い方: ./create_leetcode_problem.sh [--ts] <問題番号> [タイトル]"
  exit 1
fi

# 既存のフォルダを探す
DIR=""
for d in problems/"${NUMBER}"_*/; do
  if [ -d "$d" ]; then DIR="${d%/}"; break; fi
done

URL=""
if [ -n "$DIR" ]; then
  # 既存の問題：タイトルと URL を README か前の解答から取る
  for f in "$DIR/README.md" "$DIR/solution.php" "$DIR/solution.ts"; do
    [ -f "$f" ] || continue
    [ -n "$TITLE" ] || TITLE=$(sed -n -e "s/^# LeetCode ${NUMBER} - //p" -e "s/^ \* LeetCode Problem: ${NUMBER}\. //p" -e "s/^ \* ${NUMBER}\. //p" "$f" | head -n 1)
    [ -n "$URL" ] || URL=$(grep -o 'https://leetcode.com/problems/[^) ]*' "$f" | head -n 1 || true)
  done
fi

# problem_list.md からタイトルを取る（末尾の (new) や (x) は除く）
if [ -z "$TITLE" ]; then
  TITLE=$(sed -n "s/^ *- \[.\] ${NUMBER} \(.*\)$/\1/p" problem_list.md | sed -e 's/ *(new)//' -e 's/ *(x)//' | head -n 1)
fi

if [ -z "$TITLE" ]; then
  echo "❌ ${NUMBER} のタイトルが見つかりません。タイトルを付けて実行してください。"
  echo "例: ./create_leetcode_problem.sh ${NUMBER} \"Two Sum\""
  exit 1
fi

# 記号を除いてフォルダ名と URL を作る
CLEAN=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9 -]//g')
[ -n "$DIR" ] || DIR="problems/${NUMBER}_$(echo "$CLEAN" | tr -s ' ' '_')"
[ -n "$URL" ] || URL="https://leetcode.com/problems/$(echo "$CLEAN" | tr -s ' ' '-' | tr -s '-')/"

FILE="$DIR/solution.$EXT"

# コミットしていない解答は消さない
if [ -f "$FILE" ] && [ -n "$(git status --porcelain -- "$FILE")" ]; then
  echo "❌ $FILE にコミットしていない変更があります。先に ./update_solution.sh ${NUMBER} を実行してください。"
  exit 1
fi

mkdir -p "$DIR"
: > "$FILE"
[ "$EXT" = ts ] || echo '<?php' > "$FILE"
cat >> "$FILE" <<EOF
/**
 * ${NUMBER}. ${TITLE}
 * ${URL}
 *
 * Time:  O()
 * Space: O()
 */

EOF

echo "✅ $FILE"
echo "🔗 $URL"
