---
name: code-design
description: Use when designing, structuring, or refactoring code: where logic lives, naming real concepts and identifiers, API shape, boundary validation.
---

# Code design

Design from the call site and the domain inward.

## Naming identifiers

**No new abbreviations or single-letter names.** Use full names for variables, functions, parameters, modules. Follow existing short names already in the codebase (`ctx`, loop `i`); do not invent new ones.

## Call sites before internals

**Sketch the call first; let it dictate the signature.**
If the caller assembles pieces, sequences steps, or knows internal details, the module is leaking.

```python
# Bad — caller drives a state machine
parser = JSONParser()
parser.set_source(text)
parser.set_strict(True)
parser.run()
result = parser.get_result()

# Good
result = parse_json(text, strict=True)
```

## Domain modelling

**Name the real concept, not a convenient bag.**
If you can't say what a function or module *is* in one sentence, the concept isn't modelled. Keep thinking.

**`utils`, `base`, `misc`, `common` are smells.**
These names mean there's an unnamed concept. Find it; rename.

```python
# Bad
# utils/string_things.py
def slugify(s): ...
def html_escape(s): ...
def parse_csv_line(s): ...

# Good
# slugs.py
def slugify(s): ...
# html.py
def escape(s): ...
# csv.py
def parse_line(s): ...
```

**Ask the user before modelling an ambiguous module/function/class.**
A wrong model costs more than a clarifying question. Scope: up-front modelling decisions only.

## Ownership of logic

**Place logic on the function that owns the concern.**
A function that collects data does not also randomise it; the function that assigns owns the randomness that makes assignment fair.

```python
# Bad — collect_items quietly randomises
def collect_items():
    items = fetch_from_db()
    random.shuffle(items)
    return items

assign_to_buckets(collect_items())

# Good — assignment owns the randomness it needs
def collect_items():
    return fetch_from_db()

def assign_to_buckets(items):
    shuffled = list(items)
    random.shuffle(shuffled)
    ...
```

## Boundaries

**Validate at the edge; trust internal callers.**
User input, external APIs, file/network reads validate. Internal callers passing typed data do not. Defensive checks deep in the system hide where the boundary is.

```python
# Bad — re-validated at every layer
def handle_request(payload):
    if not isinstance(payload, dict) or "user_id" not in payload: raise ValueError(...)
    return process(payload)

def process(payload):
    if not isinstance(payload, dict) or "user_id" not in payload: raise ValueError(...)
    return store(payload["user_id"])

# Good — boundary validates, internals trust the type
def handle_request(payload: dict) -> Result:
    return process(Request.from_payload(payload))

def process(request: Request) -> Result:
    return store(request.user_id)
```

## Self-review checklist

1. Module named `utils`, `base`, `misc`, `common`, or any variant.
2. Logic placed for convenience, not on the owner.
3. Internal validation that duplicates a boundary check.
4. A name you can't explain in one sentence.
5. Designed internals before the call site.
