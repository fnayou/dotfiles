# Plan: Track the Rex `init.lua` Keybindings in the rex Package

**Number:** 0041
**Status:** Complete
**Date:** 2026-12-03
**Amendment history:** a 2026-12-14 amendment added a `resize`-mode build (live-file edit, backup,
validation); the operator dropped that amendment on 2026-12-20 and the mode was removed from the live
file and the package copy before any commit. The tasks below carry the original, approved scope. The
backup copy `~/.config/rex/init.lua.bak-20261214` predates the dropped amendment and is kept as the
user's rollback target for the stow migration.
**PRD:** [0037](../prd/0037-rex-init-lua-keybindings.md)
**Architecture:** [0033](../architecture/0033-rex-init-lua-keybindings-architecture.md)

## Objective

Track the live `~/.config/rex/init.lua` in `stow/common/rex` byte-identical, document the switch from
the real file to a stowed symlink, and record the decision. The user runs the stow; the status blocks
follow in the same commit.

## Assumptions

- PRD 0037 and Architecture 0033 are Approved (2026-12-20 scope, amendment dropped).
- The live `~/.config/rex/init.lua` is a real file and holds 12 bindings
  (`rex config check`, 2026-12-20, after the dropped mode was removed). It contains key chords and
  action names only.
- Tested build: `rex 1.0.0-preview.1` (commit `011a9bd`, API revision 31).
- Numbers: ADR `0090` (0089 taken by the herdr PR), review 0113+.
- The herdr change ships in the herdr PR (#102), not this one.

## Ordered Tasks

1. **Copy the file into the package.** Read `~/.config/rex/init.lua` (read-only) and write
   `stow/common/rex/.config/rex/init.lua` with the same bytes. Do not edit its content or header.
   Expect: `rex config check` on the copy exits 0 with `bindings: 12`.
2. **Update `stow/common/rex/README.md`.**
   - Describe the package as Rex config: keybindings plus the theme import source.
   - Add a row for `.config/rex/init.lua` → `~/.config/rex/init.lua`, "Keybindings, read by the Rex
     server; `cmd` bindings are for the macOS client".
   - Split "Activation is manual": `init.lua` is stowed (symlink, `rex config reload`); the theme is
     still imported by hand (ADR 0086).
3. **Update `docs/guides/rex-setup.md`.**
   - §1/§2: list `init.lua` in the "what this package provides" table; record the tested build
     `1.0.0-preview.1` next to Beta 0.1.0.
   - §7: replace "Optional: stow the theme file" with "Stow the package (keybindings and theme)",
     with these steps, each risky one under a `⚠️  MANUAL STEP` marker:
     1. `diff ~/.config/rex/init.lua stow/common/rex/.config/rex/init.lua` — expect no output; if it
        differs, copy the live changes into the repo first.
     2. `mv ~/.config/rex/init.lua ~/.config/rex/init.lua.pre-stow`.
     3. `stow --dir=stow/common --target="$HOME" --no-folding --simulate rex` — expect only
        `.config/rex/init.lua` and `.config/rex/themes/catppuccin-macchiato-blue`, no conflict.
     4. `stow --dir=stow/common --target="$HOME" --no-folding rex`.
     5. `rex config check` — expect `bindings: 12`; then `rex config reload`; then `rex keymap` —
        expect 12 bindings.
   - New subsection "Changing keybindings": edit `init.lua` (it is the repo file), run
     `rex config check`, then `rex config reload`. Shortcuts set with **Change Shortcut…** stay in the
     app, win over `init.lua`, and are not tracked.
   - §8: add "`rex keymap` lists the bindings" to the check list.
   - §9 Rollback: unstow with dry run first, then
     `mv ~/.config/rex/init.lua.pre-stow ~/.config/rex/init.lua`, then `rex config reload`.
   - §10: after a Rex update or an onboarding run, check `ls -l ~/.config/rex/init.lua` still shows a
     symlink; if it is a real file again, diff it against the repo and re-stow.
4. **Mirror the guide** to `website/guides/rex-setup.md` (identical copy, as today).
5. **Write ADR `docs/decisions/0090-rex-init-lua-stowed.md`** (Accepted): `init.lua` is tracked and
   stowed as a symlink; why not copy or `REX_CONFIG`; consequences (onboarding may replace the link,
   app-set shortcuts untracked). State that ADR 0086 still governs the theme; its "package is not
   stowed by default" line is superseded for the package as a whole. Add the index row to
   `docs/decisions/README.md`.
6. **Update ADR 0086 consequences** with one line pointing to ADR 0090 for the stow status. Do not
   change its decision or status.
7. **Update the other docs that say rex is not stowed:** `README.md` (status lines 32–33, package row
   line 72, line 131), `website/reference/stow.md` (package tree comment and the `--no-folding`
   note), `website/features/terminal.md` (Rex section: keybindings tracked, stow command).
8. **User-run stow (manual).** The user follows guide §7 on this Mac and reports the `rex config
   check` result. No agent runs `mv`, `stow` or `rex config reload`.
9. **Update the status blocks** in `AGENTS.md` §1–2 and `CLAUDE.md` only after task 8 succeeds: `rex`
   is stowed like the other `stow/common/` packages; its theme is still imported by hand. If the user
   does not stow, skip this task and keep "not stowed" wording in task 7.
10. **Validate** (see Validation Commands).
11. **Review.** The Reviewer runs the review on a codex worker (model `gpt-6-luna`, operator choice
    2026-12-20), writes the report
    under `docs/reviews/`, and marks this plan Complete only after a PASS with no blocking issues.
12. **Ship** on branch `feat/rex-init-lua`, staging only the paths in Files Affected (not the herdr
    change), as one Conventional Commit, for example
    `feat(rex): track init.lua keybindings and stow the rex package`.

## Files Affected

- `stow/common/rex/.config/rex/init.lua` — created
- `stow/common/rex/README.md` — modified
- `docs/guides/rex-setup.md` — modified
- `website/guides/rex-setup.md` — modified (mirror)
- `docs/decisions/0090-rex-init-lua-stowed.md` — created
- `docs/decisions/0086-rex-theme-imported-manually.md` — modified (one consequence line)
- `docs/decisions/README.md` — modified (index row)
- `README.md` — modified
- `website/reference/stow.md` — modified
- `website/features/terminal.md` — modified
- `AGENTS.md`, `CLAUDE.md` — modified (status blocks, task 9 only)
- `docs/prd/0037-rex-init-lua-keybindings.md` — amendment history updated; ships in the same PR
- `docs/architecture/0033-rex-init-lua-keybindings-architecture.md` — amendment history updated; ships in the same PR
- `docs/plans/0041-rex-init-lua-keybindings.md` — this file
- `docs/reviews/` — one review report by the Reviewer
- `brand/generated/` — regenerated only if `task brand:check` reports stale art
- Nothing is deleted.
- `$HOME`: `~/.config/rex/init.lua.bak-20261214` (backup, kept) and later the user-run stow links.

## Safety Checks

- Before starting: `git status` shows the herdr change, the three planning documents and any files
  earlier tasks created — nothing else.
- No agent runs `mv`, `rm`, `ln -s`, `stow` (except `--simulate` against a fake home) or
  `rex config reload`. The stow migration is user-run.
- Stow uses `--no-folding`; never `--adopt`.
- Guide commands use `$HOME`/`~` and repo-relative paths, never `/Users/<name>/`.
- No content from `~/Library/Application Support/rex/` or the `com.superlogical.rex` preferences
  enters the repository.
- Staged diff audited for secrets and `.DS_Store` before commit.

## Validation Commands

```bash
cmp ~/.config/rex/init.lua stow/common/rex/.config/rex/init.lua      # task 1: no output
rex config check stow/common/rex/.config/rex/init.lua                # bindings: 12, exit 0
FAKE=$(mktemp -d) && stow --dir=stow/common --target="$FAKE" --no-folding --simulate -v rex   # lists 2 links
diff -q docs/guides/rex-setup.md website/guides/rex-setup.md         # no output
grep -rn -iE "except .?rex|not stowed by default" README.md AGENTS.md CLAUDE.md website/   # none after task 9
task check:decisions
task brand:check
git diff --staged | grep -iE "password|token|api[_-]?key|secret|BEGIN.*PRIVATE|/Users/|/home/"
git diff --staged --name-only | grep -i ds_store
# user-run, after task 8:
rex keymap                                                           # 12 bindings
```

## Rollback Strategy

- Repo, before commit: `git restore --staged --worktree -- <path>` for modified files; remove the new
  untracked files created by this plan.
- After commit, before push: `git reset HEAD~1`. After push: close the PR or `git revert`.
- `$HOME`, if task 8 ran (user-run, guide §10):
  1. `stow --dir=stow/common --target="$HOME" --no-folding --simulate -D rex`, then the same without
     `--simulate`.
  2. `mv ~/.config/rex/init.lua.pre-stow ~/.config/rex/init.lua`.
  3. `rex config reload`.

## Completion Criteria

- [ ] `stow/common/rex/.config/rex/init.lua` is byte-identical to the live file and passes
      `rex config check` with 12 bindings.
- [ ] The fake-home dry run lists `init.lua` and the theme file, with no conflict.
- [ ] Package README, guide and website mirror describe the stow migration, keybinding edits,
      untracked app shortcuts, onboarding check and rollback; the two guides are identical.
- [ ] ADR 0090 is added and indexed; ADR 0086 points to it; `task check:decisions` passes.
- [ ] `README.md`, `website/` pages, `AGENTS.md` and `CLAUDE.md` agree with the actual stow state.
- [ ] `task brand:check` passes, or the art is regenerated and staged.
- [ ] The Reviewer (codex, `gpt-6-luna`) returns PASS for safety, privacy and documentation, and marks
      this plan Complete.
