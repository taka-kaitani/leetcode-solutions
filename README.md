# My LeetCode Solutions

My daily LeetCode practice, written in **PHP** and **TypeScript**.

- Solved all 75 problems of [LeetCode 75](https://leetcode.com/studyplan/leetcode-75/) in PHP.
- Since September 2025, I have been solving problems in TypeScript.
- 194 problems in total (75 with a PHP solution, 167 with a TypeScript solution).

## Structure

```
problems/{number}_{title}/
├── solution.php    # PHP solution (used for all problems from January 2027)
├── solution.ts     # TypeScript solution (September 2025 - May 2026)
└── README.md       # Problem link and notes (only for problems solved before 2027)
```

- `problem_list.md` — current plan and daily practice log
- `notes/` — notes on patterns (e.g. binary search templates)
- `tags/` — problems by topic (only for problems solved before 2027)

## 問題を解く流れ

1. `problem_list.md` で今日の問題を確認する
2. `./create_leetcode_problem.sh 242` で白紙の `solution.php` を作る
3. 25分で解く（表示された URL で提出する）
4. 解けなければ解答を読み、何も見ずに書き直す
5. 計算量（Time / Space）を埋める。必要なら Claude Code で `/review-solution 242`
6. `problem_list.md` にチェックを付ける。解答を見た問題には `(x)` も付ける
7. `./update_solution.sh 242` で push する

## Usage

```
./create_leetcode_problem.sh 242   # start: create a blank solution.php
./update_solution.sh 242           # finish: commit and push the solution and problem_list.md
```

- For a problem that is not in `problems/` or `problem_list.md`, add the title: `./create_leetcode_problem.sh 217 "Contains Duplicate"`
- When retrying a problem, the previous solution is blanked. It stays in the git history.
- Use `--ts` to solve in TypeScript.
