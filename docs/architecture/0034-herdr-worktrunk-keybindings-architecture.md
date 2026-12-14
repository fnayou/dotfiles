# Architecture: Herdr Worktrunk Keybindings

**Number:** 0034
**Status:** Approved
**Date:** 2026-12-14
**PRD:** [0038](../prd/0038-herdr-worktrunk-keybindings.md)

## Context

PRD 0038 asks for Worktrunk worktree actions and indexed workspace/agent keys to be bound in Herdr,
tracked in the herdr package. The change already exists in the working tree as an addition of 37
lines to `stow/common/herdr/.config/herdr/config.toml`; this document records the decisions behind
it and the plan ships it.

### Findings

Read-only investigation on 2026-12-14 against herdr 0.9.5 on macOS.

1. **Validation.** `herdr config check` reports `config: ok`, exit 0, on the modified config.
   It catches unknown keys and unknown tables in the tables it validates.
2. **Key syntax.** Two supported forms: the `[keys]` table takes named bindings with range values
   (`"prefix+shift+1..9"` is the documented example in the default config), and
   `[[keys.command]]` entries bind `type = "plugin_action"` commands such as `worktrunk.open`
   with an optional description.
3. **Default collisions.** `herdr --default-config` (0.9.5) lists the defaults:
   `new_worktree = "prefix+shift+g"` is the only key the change takes over. `prefix+shift+c`,
   `prefix+shift+b`, `prefix+shift+m`, `prefix+shift+e` are unbound by default
   (`new_tab = "prefix+c"`, `edit_scrollback = "prefix+e"`, no shift variants). `switch_workspace`
   and `focus_agent` default to empty strings and are documented as optional indexed bindings.
4. **Plugin actions.** Worktrunk registers itself as a Herdr plugin; `plugin_action` commands are
   forwarded to it by name. The action names used here (`worktrunk.open`, `worktrunk.open-current`,
   `worktrunk.open-with-remotes`, `worktrunk.merge`, `worktrunk.remove`) are the ones Worktrunk's
   own docs and shell integration define.
5. **Live effect.** The herdr package is stowed with `--no-folding`, so `config.toml` is a symlink
   into the repository: the working-tree edit is the live edit. A running Herdr server holds its
   old keymap until `herdr server reload-config` or a restart (precedent: review 0060).

## Proposed Structure

No new files. One modified file:

```
stow/common/herdr/.config/herdr/config.toml   # +37 lines: [keys] block, five [[keys.command]]
docs/guides/herdr-setup.md                    # new keybindings section
docs/decisions/0089-herdr-worktrunk-keys.md   # NEW ADR
docs/decisions/README.md                      # index row
```

## Design Decisions

### Decision 1: `prefix+shift+<letter>` for Worktrunk actions

One modifier ladder for one tool: `g` = picker with default branch, `c` = current branch, `b` =
include remotes, `m` = merge, `e` = remove. Letters follow Worktrunk's own CLI nouns (`wt` verbs)
loosely but are chosen to avoid every Herdr default except the deliberate `g`.

| Key | Action | Default it replaces |
|---|---|---|
| `prefix+shift+g` | `worktrunk.open` | `new_worktree` (deliberate) |
| `prefix+shift+c` | `worktrunk.open-current` | none |
| `prefix+shift+b` | `worktrunk.open-with-remotes` | none |
| `prefix+shift+m` | `worktrunk.merge` | none |
| `prefix+shift+e` | `worktrunk.remove` | none |

### Decision 2: Indexed keys for workspaces and agents

`switch_workspace = "prefix+shift+1..9"` and `focus_agent = "prefix+alt+1..9"` use Herdr's range
syntax, parallel to the built-in `switch_tab = "prefix+1..9"`. Both settings default to unbound in
0.9.5, so nothing is overwritten.

### Decision 3: No ADR numbering collision

This work takes ADR 0089 (`0089-herdr-worktrunk-keys.md`). The rex package work (PRD 0037) takes
the next free number at build time; its plan 0041 mentions 0089 and must use 0090 if this PR lands
first.

## Risks

- **Herdr may rename plugin actions.** A Worktrunk plugin update can change `command` names; the
  binding then does nothing. Detected by pressing the key and getting no picker; fix is a one-line
  edit.
- **`herdr config check` is not complete.** It does not validate that a `plugin_action` command
  name exists. The runtime check is pressing the keys (review 0054 precedent).
- **Old keymap until reload.** A running server keeps its old keys until
  `herdr server reload-config` or restart; the guide notes it.

## Open Questions

- None blocking.

## Recommended Next Step

Planner writes plan 0042: document the guide section and ADR, validate with `herdr config check`,
review, then ship the existing working-tree change plus the docs on a dedicated branch as
`feat(herdr): add worktrunk and workspace keybindings`.
