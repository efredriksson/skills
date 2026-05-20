---
name: comment-code
description: Use when writing or reviewing code comments.
---

# Commenting code

Default: no comment. Code is the documentation. A comment is a last resort, used only after restructuring fails, only to record why. Comments rot: when code changes and the comment does not, it becomes a lie.

## Decision flow

Apply in order. Stop as soon as one resolves the case.

### 1. Do you need a comment?

Default no. Would a reader who knows the language but not this change get it in 30 seconds? If yes, skip.

### 2. Can the code carry the meaning?

Try in order, then re-check step 1:

- **Rename.** Make the identifier say what the comment would say. A name lives at every call site; a comment lives once.
- **Extract a helper.** Pull the surprising block into a function whose name states the intent.
- **Model the domain.** Named type over primitive. Named constant over magic number. Enum over boolean flag.
- **Restructure.** Reorder or simplify so the surprising step is no longer surprising.

### 3. If still needed, write only the *why*

Never restate *what*. The code says it. Valid content:

- **Hidden context.** Constraint not visible in the code: browser quirk, hardware limit, undocumented API, ordering required by an external system, regulatory rule.
- **Design choice.** Why this approach when the obvious alternative looks tempting and is wrong.
- **Subtle invariant.** A condition the code depends on that a future reader could break unknowingly.
- **Workaround.** A specific bug or limitation routed around. Include enough detail to tell when it can be removed; link the upstream issue if one exists.

## Banned

- **What-comments.** `// increment the counter` above `counter += 1`.
- **Caller / origin refs.** "Used by X", "added for #123". Rots fast. Belongs in PR description or commit.
- **Vague intent.** "Handles edge case." Which one? Name it or delete.
- **Outdated comments.** When editing code, read surrounding comments and update or delete. Worse than no comment.
- **Prose slop.** No em-dashes, no "it is worth noting", no "robust"/"seamless"/"leverage". Same rules as documentation.
- **Commented-out code.** Delete it. Git history holds every version.

## Module-top usage block

The one comment that usually earns its keep: a short block at the top of a file. Purpose, primary entry point, one usage example if the API is non-obvious. Prefer this over scattered inline notes.

## TODO / FIXME

Strongly discouraged. They rarely get done; readers learn to skip them.

In order of preference:
1. **Fix it now.**
2. **Fail loudly.** `assert` or `raise NotImplementedError("X not supported because Y")`. The program reports the unhandled case; a comment does not.
3. **Open an issue.** Reference it from the code only if the path is reachable and matters at runtime.

If a `TODO` must remain, name the specific problem, the intended fix, and a tracking reference. Orphan `// TODO: fix this` is banned.

## Versus docstrings

Different rules, separate skill.

- **Docstring:** contract for a caller who will not read the implementation. Inputs, outputs, errors, side effects.
- **Inline comment:** why, for a reader already inside the code.

If you are about to inline-document a function's signature or behavior for callers, write a docstring instead.
