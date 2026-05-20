# skills

Claude Code skill bundles, organized as a marketplace.

## Install

```
/plugin marketplace add efredriksson/skills
/plugin install teal
/plugin install writing
/plugin install engineering
```

Enable/disable any plugin independently via `/plugin`.

## Plugins

- **teal** — Teal style + Busted testing.
- **writing** — Technical writing + commenting discipline.
- **engineering** — Language-agnostic coding principles.

## Adding a plugin

1. New dir under `plugins/`.
2. Add `.claude-plugin/plugin.json` (see existing for shape).
3. Register in `.claude-plugin/marketplace.json` under `plugins[]`.
