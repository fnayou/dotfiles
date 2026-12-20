# PRD: Track the Rex `init.lua` Keybindings in the rex Package

**Number:** 0037
**Status:** Approved
**Date:** 2026-12-03
**Amendment history:** a 2026-12-14 amendment added a dedicated `resize` mode to the scope; the
operator dropped that amendment on 2026-12-20 ("delete the resize mode, no need for it"). The scope
below is the original, approved scope. Architecture 0033 and Plan 0041 match it.

## Goals

- Track the Rex configuration file `~/.config/rex/init.lua` in the repository as
  `stow/common/rex/.config/rex/init.lua`, so a new Mac gets the same Rex keybindings from the repo
  instead of by hand.
- Keep the file's existing 12 bindings unchanged (session next/previous/rename, tab rename, direct
  pane resize and balance, host switch, config reload, shortcuts editor). No new or changed
  keybindings.
- Settle how the tracked file reaches Rex: stowed as a symlink, or kept as a copy source the user
  copies by hand. The architecture step decides this from the findings below.
- Update the package `README.md`, `docs/guides/rex-setup.md` and its website mirror
  `website/guides/rex-setup.md`, which today say stowing leaves a real `init.lua` alone.
- Give a safe, documented migration from the existing real `~/.config/rex/init.lua` to the tracked
  file, with dry-run first and a rollback.

## Non-Goals

- Any new or changed keybindings. The direct `ctrl+cmd+<arrow>` resize bindings stay as they are.
- Tracking Rex app preferences (`com.superlogical.rex` defaults): imported themes, dark/light theme
  IDs, interface style, shell icon theme, tab tint. They stay set by hand (ADR 0086).
- Anything under `~/Library/Application Support/rex/` (server, host, SSH, agent, upload state).
- Changing how the theme file is imported (PRD 0034, ADR 0086).
- Rex on Arch or Debian.
- Any change to other terminals' keybindings (herdr, Ghostty, Alacritty).

## User Stories

- As a Rex user, I want my keybindings tracked in the repo so that a new Mac gets them without
  re-creating them by hand.
- As the repository owner, I want edits I make to the keybindings to show up as a reviewable diff so
  that drift between the live file and the repo is visible.
- As the repository owner, I want the switch from the real `init.lua` to the tracked one to be a
  manual, dry-run-first step so that no agent or script replaces my live config.

## Constraints

- **Platform:** Rex runs on macOS here. The package stays in `stow/common/rex` (PRD 0034). The file's
  keybindings use `cmd`, which only exists on macOS; the architecture records whether this keeps the
  file in `common` or moves it, and labels macOS-only content `[macOS]`.
- **Rex is a beta / preview.** Installed build: `rex 1.0.0-preview.1` (commit `011a9bd`, built
  2026-12-02, API revision 31). Config behavior can change between builds. Findings are verified
  against this build and recorded with it.
- **Live file exists.** `~/.config/rex/init.lua` is a real file, not a symlink. Stowing the package
  as it is today would conflict on it.
- **Live file edits.** Agents never delete, move or rename the live `init.lua`. The only agent edit
  of it is one the user asks for explicitly, made after a backup copy next to it and verified by
  `rex config check`. The stow migration itself stays user-run. (For this PRD's approved scope, no
  live-file edit is needed: the file is copied into the package as it is.)
- **Rex may write to `init.lua`.** The bound action `client.shortcuts.edit` opens a shortcuts editor.
  If Rex saves shortcuts into `init.lua`, it may write through a symlink or replace it with a real
  file. The architecture must establish which, because it decides whether a symlink is safe.
- **Stow status:** `rex` is not stowed. If the chosen approach stows it, that is a first stow and
  triggers the status-block update in `AGENTS.md` and `CLAUDE.md` in the same commit (status-sync
  rule). Stowing would also link the theme file, which today is optional.
- **Config location:** Rex reads `~/.config/rex/init.lua` or `REX_CONFIG`. `REX_CONFIG` is a possible
  alternative to a symlink; the architecture weighs it.
- **Privacy:** the file holds key chords and action names only. No hosts, IDs or paths enter the repo.
- **Dependencies:** none new. The `rex` CLI is used read-only (`rex config check`, `rex version`).
  `rex config reload` and `rex keymap` are user-run or shown to the user, never agent-run against
  the live server.

## Safety Requirements

- Must not delete, move or rename the live `~/.config/rex/init.lua`.
- Must not run `stow` against `rex` without explicit user approval, and must dry-run first. Must not
  use `stow --adopt`.
- Must not run `client.config.reload`, `rex config reload` or any action that changes the live Rex
  configuration without explicit user approval. `rex config check` and `rex version` are allowed;
  the exact reload/verify commands are shown to the user.
- Must not touch `~/Library/Application Support/rex/` or the `com.superlogical.rex` defaults domain
  for writing.
- Must provide a rollback: restore the backed-up real file and, if stowed, unstow with a dry run first.
- Must not add stow or copy steps to bootstrap, install, shell-init or provisioning scripts.

## Acceptance Criteria

- [ ] `stow/common/rex/.config/rex/init.lua` exists and is byte-identical to the live
      `~/.config/rex/init.lua` at the time of the commit.
- [ ] The file's original 12 bindings are unchanged; `rex config check` passes.
- [ ] An investigation record states, for `rex 1.0.0-preview.1`, whether Rex follows a symlinked
      `init.lua`, whether the shortcuts editor writes to `init.lua`, and how it writes (in place or
      replace).
- [ ] A decision record in `docs/decisions/` states how the tracked file reaches Rex (stow, copy, or
      `REX_CONFIG`) and why; ADR 0086 is cross-referenced and stays valid for the theme.
- [ ] `stow/common/rex/README.md` lists `init.lua` with its target path and purpose.
- [ ] `docs/guides/rex-setup.md` and `website/guides/rex-setup.md` describe the migration from the
      real file (backup, dry-run, install, `rex config check`), the rollback, and no longer say that
      stowing leaves `init.lua` alone.
- [ ] If `rex` is first stowed as part of this work, `AGENTS.md` and `CLAUDE.md` status blocks are
      updated in the same commit.
- [ ] `task check:decisions` passes, and `task brand:check` passes or the generated art is
      regenerated.
- [ ] A Reviewer pass (codex worker, model `gpt-6-luna`) returns PASS for safety, privacy and
      documentation.

## Out of Scope

- Everything listed under Non-Goals.
- A sync task (`task rex:sync`) or drift check between the live file and the repo, unless the
  architecture finds a symlink unsafe and the owner approves it.
- Rex plugins or Lua modules beyond `init.lua`.
- Reporting Rex bugs to Superlogical.

## Open Questions

- Resolved 2026-12-03 (Architecture 0033): Rex loads a symlinked `init.lua`; no file watching;
  the shortcuts editor does not write `init.lua`.
- Resolved 2026-12-03 (Architecture 0033): stow the whole package with `--no-folding`.
- Resolved 2026-12-20 (operator): the proposed `resize`-mode amendment is dropped; no key changes.
