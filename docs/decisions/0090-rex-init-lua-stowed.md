# Decision: Rex `init.lua` Is Tracked and Stowed

**Number:** 0090
**Date:** 2026-12-14
**Status:** Accepted
**PRD:** 0037 — Rex `init.lua` keybindings
**Architecture:** 0033 — Rex `init.lua` keybindings

## Context

The live `~/.config/rex/init.lua` held the user's real keybindings (12 bindings migrated from herdr,
Ghostty and Alacritty) as an untracked file (PRD 0037), while the repository's rex package carried
only the theme import source (ADR 0086) and stated the package is "not stowed by default". A
2026-12-14 amendment that would have added an exclusive `resize` mode to the config was dropped by
operator decision on 2026-12-20 (the existing direct `ctrl+cmd+<arrow>` resize bindings are enough);
the mode was never committed.

## Decision

- Track the live file as `stow/common/rex/.config/rex/init.lua`, byte-identical, and stow the rex
  package as a symlink with `stow --dir=stow/common --target="$HOME" --no-folding rex`.
- The user moves the real file aside (`mv ~/.config/rex/init.lua ~/.config/rex/init.lua.pre-stow`)
  and runs the stow; agents document the steps but never run them (ADR-0086 rule kept).
- Rejected alternatives: a copy step or a `REX_CONFIG` env override — both drift from the live file
  and from stow's single-source model.

## Consequences

- ADR 0086 still governs the theme; its line "the package is not stowed by default" is superseded
  for the package as a whole: the package is stowed, the theme import stays manual.
- Rex updates or onboarding runs can replace the symlink with a real file again; the guide's
  "After a Rex update" section has the check and the recovery.
- Shortcuts set in Rex's app (Change Shortcut…, shortcuts editor) live in app preferences, win over
  `init.lua`, and stay untracked.
- `rex config check` validates the Lua and the binding count (`bindings: 12`) but cannot catch a
  misspelled action name (finding 6 of architecture 0033).
