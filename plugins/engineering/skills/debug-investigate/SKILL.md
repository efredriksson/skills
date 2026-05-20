---
name: debug-investigate
description: Instrument-first debugging for complex codebases. Use when user asks to find a bug, investigate unexpected output, or trace why something is wrong. Especially when reasoning alone is hard. Trigger: "find the bug", "why is this happening", "add debug prints", "investigate", or "/debug-investigate".
---

# Debug-Investigate

## STRICT RULES — do not deviate

> **YOU ARE FORBIDDEN FROM READING CODE TO REASON. FORBIDDEN. NOT ALLOWED. EVERY FILE READ MUST BE SOLELY TO LOCATE A PRINT INSERTION POINT — NOTHING ELSE.**

1. **Do NOT read source files to reason about the bug.** Reading is permitted only to locate the line where a print statement must go. The moment you have that line, stop reading and insert. Never read on to "understand the surrounding logic".
2. **Do NOT form a hypothesis before seeing output.** You are banned from reasoning ahead. No theories. No "probably". No "I think".
3. Add print statements/logging at the location the user points to. If the user did not point to one, locate the shallowest entry point you can find with minimal reading (function signature, top of the failing call path) and instrument there. Do not read deeper to pick a "better" spot — instrument the shallow one and let output guide you in.
4. Run the failing test only — not the full suite.
5. Read the output.
6. Based on output: add more prints upstream or around the wrong value to narrow down where it originates. Repeat.
7. Report findings from output alone. State what the output shows, not what you think the code does.

## Loop

```
ADD prints → RUN failing test → READ output → NARROW with more prints → REPEAT
```

The loop ends only when prints show the exact location a wrong value is introduced. Not before.

## Narrowing with prints (the only allowed investigation method)

When output shows a wrong value:
- **Do NOT open files to read logic.** Open a file only to add a new print near the wrong value.
- Add prints upstream of the wrong value to find where it first goes wrong.
- Add prints inside branches/loops that produce the wrong value.
- The wrong value must be traced back to its source purely through print output — not through reading code.

## When to stop

Stop and report when prints show the exact line or function where the wrong value is introduced. Hand the observation to the user — state the output, not a diagnosis.

## What NOT to do

- **DO NOT read code to understand logic. DO NOT. NOT EVER during this skill.**
- Do not read 5 files before adding a single print
- Do not reason about what the code "probably" does
- Do not form theories and then verify them by reading — verify by running
- Do not summarize architecture or explain how the system works
- Do not keep reading after finding a wrong value — add a print instead
