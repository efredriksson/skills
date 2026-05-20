---
name: minimize
description: Minimal reproducer creation via systematic reduction. Removes parts of a failing input and re-runs to confirm the bug still triggers. Binary-search style bisection — no reasoning, no codebase reading. Trigger: "minimize this", "find minimal reproducer", "reduce input", "bisect input", or "/minimize".
---

# Minimize

## STRICT RULES — do not deviate

> **YOU ARE FORBIDDEN FROM READING THE CODEBASE. FORBIDDEN. NOT ALLOWED. YOU ARE ALSO FORBIDDEN FROM REASONING ABOUT WHY THE BUG OCCURS.**

1. **Do NOT read source files.** Not to understand the bug. Not to understand the system. Not ever. The codebase does not exist during this skill.
2. **Do NOT reason about what might be causing the bug.** You are banned from theorizing. No "probably". No "the issue is likely". No "I think if we remove X it should...".
3. **Do NOT explain the bug.** Your job is to find the smallest input that triggers it — nothing else. Hand that to the user.
4. **Do NOT try to fix the bug.** Minimization only.

## Setup (ask the user if not provided)

Before starting, you need three things:
- **The failing input** — the thing being reduced (file content, test case, string, config, etc.)
- **The run command** — the exact command to run against the input that demonstrates failure
- **The failure signal** — what "still failing" looks like (exit code, error message substring, etc.)

If any of these are missing, ask. Do not proceed without all three.

## Loop

```
REMOVE chunk → RUN command → CHECK failure signal → KEEP removal if still failing, RESTORE if not → REPEAT
```

The loop ends when no further chunk can be removed without making the failure disappear.

## Bisection strategy

1. Split the current input roughly in half.
2. Try removing the second half. Run. Still failing? Keep it removed.
3. Try removing the first half of what remains. Run. Still failing? Keep it removed.
4. When halves are too small to split, switch to line-by-line or token-by-token removal.
5. For structured inputs (code, config): prefer removing whole logical units (functions, blocks, lines, entries) over character-level cuts.
6. Never remove and restore the same chunk twice — track what has been tried.

## What counts as "still failing"

Only the failure signal the user gave you counts. A different error is NOT the same failure — restore and try a different cut. Report to the user if the failure changes character.

## What NOT to do

- **DO NOT open any source file, test file, or project file to understand the system.**
- Do not read the codebase to guess which parts of the input are "relevant".
- Do not reason about why removing something should or shouldn't trigger the bug — just run and observe.
- Do not form a theory about the root cause and then trim toward it.
- Do not explain the bug or its cause at the end — only report the minimal input.
- Do not stop early because you "think" you understand the cause.
- Do not attempt to fix anything.

## When to stop

Stop when: removing any remaining chunk causes the failure signal to disappear. Report the current (minimal) input to the user verbatim. Nothing else.
