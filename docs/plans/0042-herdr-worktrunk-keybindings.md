# Plan: Herdr Worktrunk Keybindings

**Number:** 0042
**Status:** Complete
**Date:** 2026-12-14
**PRD:** [0038](../prd/0038-herdr-worktrunk-keybindings.md)
**Architecture:** [0034](../architecture/0034-herdr-worktrunk-keybindings-architecture.md)

## Objective

Ship the already-made config change (Worktrunk plugin actions, indexed workspace/agent keys) with
its guide section and ADR, as one herdr-only PR.

## Assumptions

- PRD 0038 and Architecture 0034 are Approved.
- The 37-line config addition is in the working tree and passes `herdr config check`
  (`config: ok`, verified 2026-12-14).
- Next free numbers: PRD 0038, architecture 0034, plan 0042, ADR 0089, review 0113.
- The rex planning documents (`docs/prd/0037…`, `docs/architecture/0033…`, `docs/plans/0041…`)
  are untracked and ship in the rex PR, not this one.

## Ordered Tasks

1. **Confirm the config change.** `git diff -- stow/common/herdr/.config/herdr/config.toml`
   shows only the `[keys]` block and five `[[keys.command]]` entries; `herdr config check`
   exits 0. If anything else appears, stop.
2. **Document the keys in `docs/guides/herdr-setup.md`.** Add a "Keybindings" section after the
   configuration-validation section:
   - table of the five Worktrunk keys and the two indexed ranges, from Architecture 0034
     Decision 1/2;
   - a line stating `prefix+shift+g` replaces the built-in `new_worktree`, and Worktrunk's picker
     covers switching and creating worktrees;
   - a line stating a running server holds its old keymap until `herdr server reload-config` or a
     restart;
   - note `herdr config check` validates the key syntax but not plugin action names.
3. **Write ADR `docs/decisions/0089-herdr-worktrunk-keys.md`** (Accepted): key ladder choice, the
   deliberate `new_worktree` replacement, indexed ranges chosen over re-binding `switch_tab`,
   consequences (plugin-action names can change with Worktrunk updates; `herdr config check`
   cannot validate them). Add the index row to `docs/decisions/README.md`.
4. **Validate** (see Validation Commands).
5. **Review.** The Reviewer runs the review on a codex worker (model `gpt-6-sol`), writes the
   report under `docs/reviews/`, and marks this plan Complete only after a PASS with no blocking
   issues.
6. **Ship** on branch `feat/herdr-worktrunk-keys`, staging only:
   `stow/common/herdr/.config/herdr/config.toml`, `docs/guides/herdr-setup.md`,
   `docs/decisions/0089-herdr-worktrunk-keys.md`, `docs/decisions/README.md`,
   `docs/prd/0038-herdr-worktrunk-keybindings.md`,
   `docs/architecture/0034-herdr-worktrunk-keybindings-architecture.md`,
   `docs/plans/0042-herdr-worktrunk-keybindings.md`, the review report.
   One Conventional Commit: `feat(herdr): add worktrunk and workspace keybindings`.
7. **Push and open the PR** with `gh pr create`; report the PR URL to the operator, who merges.

## Files Affected

- `stow/common/herdr/.config/herdr/config.toml` — already modified (shipped as is)
- `docs/guides/herdr-setup.md` — modified
- `docs/decisions/0089-herdr-worktrunk-keys.md` — created
- `docs/decisions/README.md` — modified (index row)
- `docs/prd/0038-herdr-worktrunk-keybindings.md` — created
- `docs/architecture/0034-herdr-worktrunk-keybindings-architecture.md` — created
- `docs/plans/0042-herdr-worktrunk-keybindings.md` — this file
- `docs/reviews/` — one review report
- Nothing is deleted.

## Safety Checks

- Staged paths are herdr/config/docs only; no rex document, no `.DS_Store`.
- `git diff --staged | grep -iE "password|token|api[_-]?key|secret|BEGIN.*PRIVATE|/Users/|/home/"`
  is empty before commit.
- No agent runs `herdr server reload-config` (the change is already live on disk; the operator
  reloads).

## Validation Commands

```bash
herdr config check                                          # config: ok, exit 0
git diff --check                                            # no whitespace errors
git status --short                                          # only expected paths
git diff --staged --name-only | grep -i ds_store            # empty
git diff --staged | grep -iE "password|token|api[_-]?key|secret"   # empty
task check:decisions                                        # passes
```

## Rollback Strategy

- Before commit: `git restore --staged --worktree -- <path>` for the modified files; delete the
  new untracked docs. The config change itself is reverted by restoring `config.toml` from `git`.
- After push: close the PR or `git revert`.

## Completion Criteria

- [ ] Config change and docs pass validation; `herdr config check` is ok.
- [ ] Guide and ADR describe the keys, the `new_worktree` replacement and the reload note.
- [ ] Reviewer PASS; plan marked Complete.
- [ ] One herdr-only commit on its branch; PR opened and reported.
