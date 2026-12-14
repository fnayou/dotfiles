# Decision: Herdr Worktrunk and workspace keybindings

**Number:** 0089
**Date:** 2026-12-14
**Status:** Accepted

## Context

Worktrunk worktree actions were available in Herdr only by typing their commands. Herdr 0.9.5
exposes keybinding tables (`[keys]` and `[[keys.command]]` with `type = "plugin_action"`), and
workspace/agent jumping (`switch_workspace`, `focus_agent`) supports indexed range keys such as
`prefix+shift+1..9`.

## Decision

Bind in `stow/common/herdr/.config/herdr/config.toml`:

- Worktrunk actions on a `prefix+shift+<letter>` ladder: `g` → `worktrunk.open`,
  `c` → `worktrunk.open-current`, `b` → `worktrunk.open-with-remotes`,
  `m` → `worktrunk.merge`, `e` → `worktrunk.remove`.
- `switch_workspace = "prefix+shift+1..9"` and `focus_agent = "prefix+alt+1..9"`.

`prefix+shift+g` deliberately replaces Herdr's built-in `new_worktree` default binding; no other
collision with the 0.9.5 defaults exists (`prefix+c` / `prefix+e` defaults lack shift;
`switch_workspace` / `focus_agent` are unbound by default). The rex track documents its key
decisions separately in ADR 0090.

## Consequences

- `herdr config check` validates key syntax but does not know plugin action names: a misspelled
  action still prints `config: ok` and fails only when invoked.
- A running Herdr server keeps the old keymap until `herdr server reload-config` or a restart.
- Upstream Worktrunk action names can change between versions; bindings follow the names of the
  installed Worktrunk plugin.
