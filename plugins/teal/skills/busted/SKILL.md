---
name: busted
description: Use when writing or running Busted tests in Lua/Teal projects.
---

# Busted

Goals: low test maintenance, easy refactoring. Test at interfaces with depth, keep tests declarative, prefer real implementations to fakes.

## What to test

Test modules with a contract callers depend on. Internal helpers, shallow adapters: covered transitively.

Does X have a caller-facing interface? If no, test through the caller. Could a refactor split/merge X without changing observable behavior? If yes, test belongs above X.

Use a fake only when the real one is slow, non-deterministic, or hits network/filesystem. Never mock your own modules — boundary is wrong if you need to.

## Declarative shape

Each `it` reads like a case: input, expected, nothing else. Wiring lives in helpers.

- One `describe` per behavior; string names the behavior.
- `it` strings as indicative sentences ("returns nil when..."), not "should".
- Helper takes input + expected, runs assertion. `it` body is one helper call.
- Inline source in `[[ ... ]]` heredocs. `dedent` helper strips common indent.
- Large/binary inputs → `fixtures/` next to specs.
- Extract helper after the same shape repeats in 3+ `it` blocks. Earlier is premature.

```lua
local helpers = require("spec.<package>.helpers")

describe("<behavior>", function()
   it("does X when Y", helpers.transform([[ <input> ]], [[ <expected> ]]))
   it("leaves input unchanged when Z", helpers.unchanged([[ <input> ]]))
end)
```

## Running

- `busted spec/` runs all. Flags in `.busted` at project root.
- **Teal:** suite must call `require("tl").loader()` before requiring any `.tl`. Lives either at top of every spec or in shared helpers (often `spec/<package>/helpers.lua`). Without it, `require` falls back to stale compiled files — tests pass against old code.
- Never use `lua -e` or bare `lua` to check a change. Loads compiled files, not the `.tl` just edited. Use `busted`.

## Assertions

- `assert.are.same(a, b)` for tables (deep). Default for structured values.
- `assert.are.equal(a, b)` primitives only. On tables: reference compare, almost always false. Most common foot-gun.
- `assert.is_true(x)` strict `true`. `assert.is.truthy(x)` any non-`false`/non-`nil`. Match the contract.
- `assert.has_error(fn, "fragment")` for throws. Pair with `assert.has.no.errors(fn)` on happy path.
- Assert the smallest observable thing that proves the behavior. Whole-table comparisons when one field carries meaning → brittle.

## Debugging failures

Default output is dots — no signal on which test ran. Flags:

- `busted --list <path>` — enumerate without running. Prints `file:line: <description>`.
- `busted --filter="<lua pattern>" <file>` — focus one test. Matches concatenated describe + it.
- `busted -o gtest <file>` — per-test pass/fail with file:line.
- `busted -v` — verbose stack frames on failure.
- `busted --repeat=20 --filter="<pattern>"` — flake hunt. 19/20 = order/time-dependent.
- `pending("reason")` for unfinished. Shows in output, won't be forgotten like `it.skip` or commented-out.

## Anti-patterns

- **"Should" naming.** `it("returns nil when the list is empty")`, not `it("should return nil when empty")`.
- **Passes against broken code.** When adding a test, break the covered code and confirm failure.
- **Brittle assertions:**
  1. Exact error-string match. Match substring or extract structure.
  2. Asserting internal structure (AST ordering, private fields). Assert observable output.
  3. Whole-table compare when one field matters. Assert that field.
- **Mocking your own modules.** Wrong boundary. Fakes are for filesystem, network, clock.
