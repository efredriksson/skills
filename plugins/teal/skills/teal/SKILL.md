---
name: teal
description: Use when editing or reviewing Teal (.tl) code.
---

# Teal style

The type checker is a feature. Give it enough info to help you.

## Types

**Never `local x: T` then conditionally assign.**
Extract a function returning `T`.

```teal
-- Bad
local result: Foo
if condition then
    result = ...
else
    result = ...
end

-- Good
local function compute(): Foo
    if condition then
        return ...
    else
        return ...
    end
end
local result = compute()
```

**Every `record` has a `.new()` constructor.**
Define `T.new(...)` (or `module.new(...)`, see Module structure) that fully initialises the record. Base it on `setmetatable({}, { __index = T })`. See [record-template.tl](record-template.tl).

Where the constructor lives controls where `new` is declared:

- Constructor on the record (`T.new(...)`): declare `new: function(...): T` inside the record body.
- Constructor on the module (`module.new(...)`): no `new` field in the record body. The function lives on the module table.

**No `as` casts or `any` to silence the type checker.**
Exception: repeating an existing cast pattern. New casts require user permission; default-deny.

## Structure

**Geometry and relational ops live as methods on the type.**
`a:vector_to(b)`, not `vectors.new(b.x - a.x, b.y - a.y)`.

**Construct groups complete at declaration; no post-hoc `table.insert`.**

```teal
-- Bad
local group = collision.new_group(soft_blocks, pressure_blocks)
for _, b in ipairs(hard_blocks) do
    table.insert(group, b)
end

-- Good
local group = collision.new_group(soft_blocks, pressure_blocks, hard_blocks)
```

**Shared resources live on the container, not per entity.**
Hold the resource once on the container record; pass the reference into entities at construction.

## Iteration

**Reverse-iterate when removing in-place.**

```teal
for i = #list, 1, -1 do
    if list[i]:is_complete() then
        table.remove(list, i)
    end
end
```

## Naming

**Private methods: leading underscore.**
`Worker:_tick()`, `Cell:_recompute_bounds()`.

**Define predicates/comparators as named locals above the call.**
No inline anonymous functions for non-trivial logic.

```teal
-- Bad
table.sort(cells, function(a, b) return a.distance < b.distance end)

-- Good
local function distance_to_corner(first: Cell, second: Cell): boolean
    return first.distance < second.distance
end
table.sort(cells, distance_to_corner)
```

## Idioms

**No `x and a or b` for non-trivial conditions.**
Use `if/elseif/end`.

## Module structure

A Teal module is a file returning one table. Filename matches the module name (lowercase); caller does `local foo = require("foo")`.

**File order:**

1. `require` lines.
2. `local type` aliases (e.g. `local type Point = points.Point`).
3. `local record` declarations (PascalCase).
4. Module table: `local foo = { Foo = Foo, ... }`.
5. Constructors and methods.
6. Free functions on the module table.
7. `return foo`.

**No globals.** Every declaration is `local`. Only the returned table escapes.

**Single-concept module: constructor on the module table.**
Use `foo.new(...)`, not `Foo.new(...)`. See [module-template.tl](module-template.tl).

**Multi-concept module: constructor on each record.**
Use `Region.new(...)` and `Regions.new(...)` on the records; free functions on the module table. See [module-multi-template.tl](module-multi-template.tl).

**No module-level mutable state.** Load-once resources (images, fonts) are fine. Anything that mutates lives on a record instance.

**One concept per module.** If records don't share a domain concept, split the file.

## Self-review checklist

1. New `record` without `.new()`.
2. Inline anonymous predicate or comparator.
3. `local x: T` then conditional assign.
4. New `as` cast or `any` widening.
5. Forward iteration over a list being mutated.
6. Module-level mutable state.
