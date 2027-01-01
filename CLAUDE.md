# Claude Code Instructions for LeetCode Solutions Project

## Project Overview

This is a LeetCode interview preparation repository. The user is preparing for coding tests at Japanese companies (2027) and follows the plan at the top of `problem_list.md`. Reply in Japanese. The primary purpose is to practice for technical interviews and maintain consistency in problem-solving.

## Code Review Guidelines

When reviewing solutions in the "LeetCode Review" chat, focus on **interview readiness**:

1. **Correctness**: Verify the solution handles all cases correctly
2. **Complexity Analysis**: Ensure the Time / Space complexity lines are filled in and accurate. No other explanation is needed
3. **Interview Clarity**: Check if the solution is clear and easy to explain under pressure
   - Prefer simpler approaches over clever optimizations if equally valid
   - Flag overly complex code that would be hard to explain in 30 minutes
4. **Interview Anti-patterns**: Watch for:
   - Unnecessary premature optimization
   - Overly abstracted code for simple problems
   - Missing edge case handling
   - Poor variable naming that obscures logic

## Project Structure

```
problems/{number}_{title}/
├── solution.php     # PHP solution file (used for all problems from January 2027)
├── solution.ts      # TypeScript solution file (September 2025 - May 2026)
└── README.md        # Problem link and notes (only for problems solved before 2027)
```

`tags/` lists problems by topic. It is not updated for problems solved from 2027.

## Workflow

- **User solves, Claude reviews**: The user writes solutions independently, then asks for review
- **Don't implement solutions proactively**: Only write code when explicitly requested
- **Don't create documentation proactively**: No unsolicited README files or comments
- **Focus on interview lens**: When reviewing, think "Could this be written within 25 minutes?"

## Scripts

The project includes helper scripts:
- `./create_leetcode_problem.sh <number> [title]`: create a blank `solution.php` (`--ts` for TypeScript). Blanks the previous solution when retrying
- `./update_solution.sh <number>`: commit and push the solution and `problem_list.md`

## Solution Conventions

- Solutions use PHP unless the user asks for TypeScript
- Comments are in Japanese and kept short
- Time limit is 25 minutes per problem
- Keep solutions focused and interview-appropriate (avoid over-engineering)
