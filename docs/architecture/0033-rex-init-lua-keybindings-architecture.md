# Architecture: Track the Rex `init.lua` Keybindings in the rex Package

**Number:** 0033
**Status:** Approved
**Date:** 2026-12-03
**Amendment history:** a 2026-12-14 amendment added a dedicated `resize` mode (its findings 8–9 and
Decision 6); the operator dropped that amendment on 2026-12-20. This document carries the original,
approved scope.
**PRD:** [0037](../prd/0037-rex-init-lua-keybindings.md)

## Context

PRD 0037 asks for the live `~/.config/rex/init.lua` (12 keybindings, migrated from herdr, Ghostty and
Alacritty) to be tracked in `stow/common/rex`, and for a decision on how the tracked file reaches Rex.
No key changes: the existing 12 bindings stay as they are.

Today `stow/common/rex` holds only the theme import source, `README.md` and `.stow-local-ignore`. The
package is not stowed. Guide §7 tells the user to stow with `--no-folding` so a real `init.lua` is left
alone.

### Findings

Read-only investigation on 2026-12-03 against `rex 1.0.0-preview.1` (commit `011a9bd`, built
2026-12-02) on macOS, plus the Rex documentation at `https://www.superlogical.com/rex/docs/`
(`customize/config.md`, `customize/keyboard-shortcuts.md`, `reference/lua.md`, `reference/cli.md`,
`reference/mac-actions.md`).

1. **Config location.** The server reads `$XDG_CONFIG_HOME/rex/init.lua`, else
   `~/.config/rex/init.lua`. `REX_CONFIG` overrides it, but "must be set in the environment of the Rex
   server process, since the server is what reads the file". On macOS the app starts the server, so
   `REX_CONFIG` would need a launchd or app-environment change. `rex server start --config PATH` exists
   too.
2. **Symlinks load.** The docs do not mention symlinks. Tested: a scratch `init.lua` symlinked to a
   copy of the live file passes `rex config check <path>` with the same result as the live file
   (`bindings: 12`, exit 0). The loader reads through the link.
3. **No file watching.** "Rex does not currently watch for file changes; you must use the CLI."
   `rex config reload` (or the `client.config.reload` action, bound to `alt+cmd+,`) re-reads the file.
   A failed reload keeps the last good keys. So a symlink needs no watcher, and edits made in the repo
   take effect on the next reload.
4. **The shortcuts editor does not write `init.lua`.** `client.shortcuts.edit` is the app's
   **Change Shortcut…** command. The docs describe its shortcuts as a separate, higher-priority layer:
   "A shortcut set in the app therefore wins over the configuration file." The live `init.lua` has not
   changed since 2026-11-18, and the app preferences hold no custom shortcut data today (only
   `Shortcuts.*Prompt` flags). Where the app stores a changed shortcut is not documented. Either way,
   it is not in `init.lua`, so it cannot break a symlink. It also cannot be tracked.
5. **Who wrote `init.lua`.** Its header says it was migrated from herdr, Ghostty and Alacritty. The
   app's onboarding (`client.onboarding`, keywords "migrate import keybindings theme … ghostty") is the
   likely writer. How onboarding writes the file (in place or replace) is not documented. A replace
   would turn the symlink back into a real file. Onboarding is user-run, not automatic.
6. **`cmd` and platforms.** `cmd` has the aliases `super`, `meta` and `win`. The docs do not say how
   it maps on Linux, and the Lua API has no platform check. The file is read by the **server**, and a
   Mac client can attach to a server on another machine (`rex -S HOST`). The bindings describe the
   Mac client's keyboard, whatever OS the server runs on.
7. **Validation.** `rex config check [PATH]` loads a file without changing anything and exits 1 on an
   error. It does not catch misspelled action names. `rex keymap` shows what the running server loaded.

## Proposed Structure

```
stow/common/rex/
├── .stow-local-ignore                          # unchanged
├── README.md                                   # adds init.lua row; activation section split
└── .config/rex/
    ├── init.lua                                # NEW: byte-identical copy of the live file
    └── themes/
        └── catppuccin-macchiato-blue           # unchanged

docs/guides/rex-setup.md                        # §7 rewritten: migrate init.lua, then stow
website/guides/rex-setup.md                     # mirror of the guide
docs/decisions/0090-rex-init-lua-stowed.md      # NEW ADR (0089 taken by the herdr PR)
docs/decisions/README.md                        # index row
```

After stowing with `--no-folding`, `~/.config/rex/` stays a real directory and holds two symlinks:
`init.lua` and `themes/catppuccin-macchiato-blue`.

## Design Decisions

### Decision 1: Stow `init.lua` as a symlink

| Option | For | Against |
|---|---|---|
| **Stow (symlink)** | Repo is the live file; edits are a git diff; `rex config reload` picks them up; same mechanism as every other package | Onboarding may replace the link (finding 5) |
| Copy by hand | Nothing in `$HOME` points at the repo | Drift is silent; every edit is made twice |
| `REX_CONFIG` | No file in `~/.config/rex/` | Must reach the app-launched server's environment: launchd or app changes, outside the repo's scope |

**Chosen: stow.** Findings 2–4 remove the main risk: Rex reads through the link, does not watch the
file, and the shortcuts editor does not write to it. The onboarding risk is covered by a check in the
guide (`ls -l ~/.config/rex/init.lua` after running onboarding).

### Decision 2: Stow the whole package with `--no-folding`

Stow cannot link one file of a package. Stowing `rex` links both `init.lua` and the theme file. The
theme link is harmless: Rex does not read that path (ADR 0086), and it gives a stable import source.
`--no-folding` keeps `~/.config/rex/` and `themes/` as real directories, so anything Rex adds there
later stays out of the repository.

### Decision 3: The user moves the real file aside first

The live real file conflicts with the package. The guide documents, as `⚠️ MANUAL STEP`s:

1. Compare: `diff ~/.config/rex/init.lua stow/common/rex/.config/rex/init.lua`. Expect no output.
2. Move the real file aside to `~/.config/rex/init.lua.pre-stow`. This name is outside the package and
   does not conflict with it.
3. Dry run: `stow --dir=stow/common --target="$HOME" --no-folding --simulate rex`.
4. Install with the same command without `--simulate`.
5. Verify: `rex config check` (expect `bindings: 12`), then `rex config reload`, then `rex keymap`
   (expect 12 bindings).

Rollback: unstow with a dry run first, then move `init.lua.pre-stow` back. No agent runs these steps.

### Decision 4: Keep the package in `stow/common/`

The bindings use `cmd`, but they describe the Mac client's keys (finding 6), and the file is read by
whichever server the client attaches to. A Linux server stowing this package would give the same keys
to the same Mac client. The file therefore stays platform-neutral in placement, and the README labels
the `cmd` bindings `[macOS client]`. Stowing it on Arch or Debian servers is not part of this work.

### Decision 5: First stow changes the status blocks

`rex` is not stowed today. Stowing it is a first stow. The status blocks in `AGENTS.md` §1–2 and
`CLAUDE.md` move `rex` from "not stowed" to stowed, in the same commit as the package change. The
user runs the stow before that commit. If the user decides not to stow, the blocks stay as they are,
and the README and guide still describe the stow path.

### Decision 6: ADR number 0090

Architecture 0034 (herdr worktrunk keys) took ADR 0089. This work writes
`0090-rex-init-lua-stowed.md`; the reference in plan 0041 and the index row follow.

## Risks

- **Onboarding replaces the symlink.** The repo copy then goes stale without notice. Mitigation:
  guide note and an `ls -l` check. Detectable later with
  `diff ~/.config/rex/init.lua stow/common/rex/.config/rex/init.lua`.
- **App-set shortcuts are not tracked.** Shortcuts changed with **Change Shortcut…** live in the app,
  win over `init.lua`, and are invisible to the repo. The guide says to make lasting changes in
  `init.lua` instead.
- **Rex is a preview build.** Config location, reload or onboarding behavior can change. Findings are
  pinned to `1.0.0-preview.1`; guide §10 asks for a re-check after an update.
- **Edits through the link change the repo.** Editing `~/.config/rex/init.lua` edits the tracked file
  and shows up in `git status`. This is intended, the same as every other stowed package.
- **A broken edit.** A syntax error makes the reload fail; Rex keeps the last good keys. The guide
  says to run `rex config check` before `rex config reload`.

## Open Questions

- None blocking. Whether onboarding writes in place or replaces the file stays unknown; finding it out
  needs a live onboarding run, which the user may do after stowing and report.

## Recommended Next Step

Planner amends plan 0041: copy the live file into the package byte-identical, update the package
README, guide §4/§7/§9/§10 and the website mirror, add ADR 0090 and its index row, then a user-run
stow with dry run, then the status-block update, `task check:decisions`, `task brand:check`, and
review by a codex worker (model `gpt-6-luna`).
