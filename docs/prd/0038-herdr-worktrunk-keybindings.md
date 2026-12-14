# PRD: Herdr Worktrunk Keybindings

**Number:** 0038
**Status:** Approved
**Date:** 2026-12-14

## Goals

- Bind Worktrunk's worktree actions to Herdr prefix keys, so switching, creating, merging and
  removing worktrees happens from the Herdr keyboard without leaving the multiplexer.
- Add indexed workspace keys: `prefix+shift+1..9` jumps to workspace N and `prefix+alt+1..9`
  jumps to agent N, matching the existing `switch_tab = "prefix+1..9"` pattern.
- Deliver the change in the tracked herdr package (`stow/common/herdr/.config/herdr/config.toml`),
  which is stowed, so the change is live on this Mac and reaches other machines on re-stow.
- Document the new keys in the herdr setup guide.

## Non-Goals

- Changing any other Herdr keybinding or default.
- Changing Worktrunk itself, its CLI, or its `worktrunk.config.toml`.
- Any Rex, Ghostty or Alacritty keybinding change.
- New Herdr theme, layout or workspace behavior beyond the indexed key bindings.
- Worktrunk actions not listed below (for example `worktrunk.open-help` style plugin actions).

## User Stories

- As a Herdr user, I want `prefix+shift+g` to open the Worktrunk worktree picker so that I can
  switch or create a worktree without typing `wt` in a shell.
- As a Herdr user, I want dedicated keys for the current-branch picker, the picker including
  remote branches, merge-into-target and worktree removal, so the common Worktrunk flows are one
  chord away.
- As a Herdr user, I want `prefix+shift+1..9` to jump straight to workspace N so that workspace
  navigation matches tab navigation by memory.
- As the repository owner, I want the bindings tracked in the herdr package so that every machine
  gets them from a normal stow.

## Constraints

- **Platform:** herdr is cross-platform; the config lives in `stow/common/herdr` and uses only
  Herdr's own key syntax. No package-manager or OS-specific command is involved.
- **Herdr version:** tested against herdr 0.9.5 on macOS (`herdr config check` → `config: ok`,
  exit 0, 2026-12-14). The `[keys]` table and `[[keys.command]]` entries are supported by this
  build.
- **Deliberate replacement:** `prefix+shift+g` replaces Herdr's built-in `new_worktree`
  (`herdr --default-config` lists `new_worktree = "prefix+shift+g"`). Worktrunk's picker covers
  creating and switching worktrees, so the built-in is superseded, not lost.
- **No other collisions:** verified against the 0.9.5 default config: `prefix+shift+c` (default
  `new_tab` is `prefix+c` without shift), `prefix+shift+b`, `prefix+shift+m`, `prefix+shift+e`
  (default `edit_scrollback` is `prefix+e` without shift), `switch_workspace` (default unbound)
  and `focus_agent` (default unbound) are all free.
- **Command keys are plugin actions:** the Worktrunk bindings use
  `type = "plugin_action"` with `command = "worktrunk.<action>"`; Herdr forwards them to the
  Worktrunk plugin.
- **Privacy:** the config holds key chords, action names and short descriptions only.
- **Stow status:** the herdr package is already stowed; the edited file is the live config, so the
  change is active immediately and no status-block update is needed.

## Safety Requirements

- Must pass `herdr config check` with exit 0.
- Must not remove or overwrite any other keybinding in `config.toml`.
- Must not stage unrelated files with this change (the rex planning documents ship separately).
- Must keep the file secret-free; only key chords, plugin action names and descriptions.

## Acceptance Criteria

- [ ] `herdr config check` returns `config: ok`, exit 0.
- [ ] `config.toml` sets `switch_workspace = "prefix+shift+1..9"` and
      `focus_agent = "prefix+alt+1..9"` under `[keys]`, with comments.
- [ ] Five `[[keys.command]]` entries exist for `worktrunk.open` (`prefix+shift+g`),
      `worktrunk.open-current` (`prefix+shift+c`), `worktrunk.open-with-remotes`
      (`prefix+shift+b`), `worktrunk.merge` (`prefix+shift+m`) and `worktrunk.remove`
      (`prefix+shift+e`), each `type = "plugin_action"` with a one-line description.
- [ ] No other line of `config.toml` changes beyond the added block.
- [ ] `docs/guides/herdr-setup.md` documents the new keys and the deliberate
      `prefix+shift+g` replacement.
- [ ] A decision record in `docs/decisions/` records the key choices and the replacement of
      `new_worktree`.
- [ ] `task check:decisions` passes.
- [ ] A Reviewer pass returns PASS for safety, privacy, cross-platform and documentation.

## Out of Scope

- Everything listed under Non-Goals.
- Binding Worktrunk actions in other multiplexers or terminals.
- A drift check between the live Herdr config and the repo (the package is stowed; drift shows in
  `git status`).

## Open Questions

- None. The key set was chosen against the 0.9.5 defaults and validated with
  `herdr config check`; conflicts are documented above.
