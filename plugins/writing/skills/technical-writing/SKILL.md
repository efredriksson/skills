---
name: technical-writing
description: Phased workflow for clear technical prose. Define the reader, outline, draft, then revise top-down. Cut AI-slop patterns (em-dashes, false contrast, vague metaphors, hedging). Trigger when drafting docs, READMEs, ADRs, design notes, or PR descriptions.
---

# Technical writing

Writing is staged, not one-shot. Each phase has a different job. Do them in order. Do not polish sentences you will later delete, and do not draft prose before you know who reads it.

The phases below are the workflow. The principles and banned-patterns sections at the end are references you check during the relevant phase, not a separate pass.

## Phase 1: Define the reader and the goal

Before writing any prose, write down (in a scratch block, comment, or your own head):

1. **Reader.** One concrete description. Not "developers." Instead: "a backend engineer who has used Postgres but has never seen this codebase." Name what they already know and what gap this document fills.
2. **Goal.** One sentence. What can the reader do or decide after reading? If you cannot finish the sentence "After reading this, the reader will...", you do not yet have a goal.
3. **Scope.** What is in, what is out, what prerequisites are assumed. State prerequisites at the top of the final document.

Watch for the curse of knowledge: the thing obvious to you is often the exact thing missing for the reader. When in doubt, name the obvious thing.

## Phase 2: Outline

1. Write the headings first, in the order a reader will scan them.
2. Front-load keywords in each heading. A reader who only reads headings should get the gist.
3. Lead with the claim or answer. Reasons and detail follow.
4. One idea per section. If a section has two ideas, split it.

Do not start drafting prose until the outline holds together on its own.

## Phase 3: Draft

1. Write fast and ugly. Do not edit while drafting.
2. Use placeholders like `[TODO: cite benchmark]` or `[TODO: example]` instead of stopping to look something up.
3. Aim for completeness of ideas, not polish. The next phase fixes the prose.

## Phase 4: Revise top-down

Revise in this order. Top-down matters: polishing a sentence inside a section you later delete is wasted work.

1. **Document level.** Does the draft match the reader and goal from Phase 1? Cut whole sections that do not. Reorder sections if the scan order is wrong.
2. **Paragraph level.** Does each paragraph do one job? Does its lead sentence carry that job? If the lead sentence is buried in the middle, move it to the top.
3. **Sentence level.** One idea per sentence. Active voice. Present tense. Start with a verb where possible. Replace "you can do X" with "do X". Replace "there is a function that does X" with "function `foo` does X".
4. **Word level.** Cut every word that can be removed without losing meaning. If a word is doing no work, delete it.

## Phase 5: Cut slop

Run this pass explicitly. These patterns are banned. Search the draft for each one.

- **Em-dashes (`—`).** Replace with a period, comma, parentheses, or colon. The em-dash is the single strongest AI-slop tell. Do not use it even when "correct."
- **False-contrast scaffolding.** Phrases like "it is not just X, it is Y", "not only X but also Y", or "X is not Z, Y is not W" when the contrast adds no information. If X is a strawman nobody claimed, delete the whole construction and state Y directly.
- **Vague metaphors and intensifiers.** Replace with the specific thing. Common offenders: *landing cleanly, robust, seamless, leverage, unlock, delve, powerful, comprehensive, holistic, journey, ecosystem, at scale, elevate, streamline.* If you cannot replace the word with a concrete claim, the sentence is empty and should be cut.
- **Hedging and filler openers.** Delete entirely: *it is worth noting that, essentially, in essence, arguably, perhaps, it should be noted, of course, clearly, simply, basically, fundamentally.*
- **Empty transitions.** *Moreover, furthermore, additionally* when the next sentence already follows logically. Just write the next sentence.
- **Weak verbs at sentence start.** "You can store files online" becomes "Store files online." "There is a flag that controls X" becomes "Flag `--foo` controls X."

If a sentence contains two or more of these patterns, rewrite the sentence from scratch rather than patching it.

## Phase 6: Self-edit

1. Read the document aloud, or simulate reading it aloud. If a sentence makes you trip, rewrite it.
2. Re-check against Phase 1. Did the goal drift during drafting? If yes, either fix the draft or update the goal and revise again.
3. Re-read once with the reader's frame, not the writer's. The reader does not have the context you have. Mark anything that assumes hidden context, and either explain it or link to it.

## Principles (reference)

- Lead with the claim. Reasons follow.
- Concrete beats abstract. Name the thing. Give the example.
- One idea per sentence. Short sentences and fragments are fine.
- Active voice. Present tense. Sentence-case headings.
- Oxford comma.
- Contractions are fine in prose. Avoid them in formal specs and ADRs.
- If a sentence can be deleted without losing meaning, delete it.
- If a word can be deleted without losing meaning, delete it.

## Banned patterns (quick reference)

| Do not write | Why | Write instead |
| --- | --- | --- |
| `—` (em-dash) | AI-slop tell | `.` or `,` or `()` or `:` |
| "It is not just X, it is Y" | Empty contrast | State Y directly |
| "robust", "seamless", "leverage", "unlock" | Vague | The specific behavior |
| "It is worth noting that..." | Filler opener | Delete the opener |
| "You can do X" | Weak verb | "Do X" |
| "There is a function that..." | Weak verb | "Function `foo` does..." |
| "Moreover," / "Furthermore," | Empty transition | Just write the next sentence |
