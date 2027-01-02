# Plan: Doctor Honours Each Package's `.stow-local-ignore`

**Number:** 0043
**Status:** Complete
**Date:** 2027-01-02
**PRD:** none: bug fix in an existing read-only check, no new behaviour
**Architecture:** none: one function in `scripts/doctor.sh`
**Implementation review:** [0115](../reviews/0115-doctor-stow-local-ignore-implementation-review.md)

## Objective

Stop `task doctor` from reporting `FAIL: codex — 1 of 2 file(s) not linked into $HOME` on a
correctly stowed machine. The doctor must count a file as managed only when GNU Stow would link it,
that is, when the package's `.stow-local-ignore` does not exclude it.

## Problem

`scripts/doctor.sh` (Stow package section) decides which files of a package Stow manages with a
hard-coded list:

```bash
case "$rel" in
  README.md | .stow-local-ignore | *.example | tests/*) continue ;;
esac
```

It never reads the package's `.stow-local-ignore`. `stow/common/codex/.stow-local-ignore` lists
`config.toml` on purpose: `scripts/codex-sync.sh` says the live `~/.codex/config.toml` must stay a
regular file, synced with `task codex:sync`, never a link. Stow honours that and links only the
theme, but the doctor counts `config.toml` as managed and unlinked, so it fails a correct machine.
The dry run it recommends (`stow … --simulate codex`) finds nothing to link.

Seen on the macOS machine on 2027-01-02, after `v2026.12`: every other package passes.

## Assumptions

- GNU Stow 2.4.1's matching rules (`Stow.pm`, `ignore` and `compile_ignore_regexps`) are:
  - each line of `.stow-local-ignore` is a Perl regex; blank lines and `#` comments are skipped;
  - a regex with no `/` is matched against the path's basename, anchored as `^(regex)$`;
  - a regex with a `/` is matched against `/<path relative to the package>`, anchored as
    `(^|/)(regex)(/|$)`;
  - Stow tests every directory on the way down, so an ignored directory excludes its whole subtree;
  - `^/\.stow-local-ignore$` is always ignored;
  - when a package has no local file, Stow falls back to `~/.stow-global-ignore`, then to its
    built-in defaults.
- Perl is present wherever Stow runs: Stow is a Perl program.
- Today every package under `stow/` has its own `.stow-local-ignore`.
- Work happens on branch `fix/doctor-stow-ignore`, in the worktree
  `~/works/dotfiles.doctor-stow-ignore`, based on `origin/main` (`38fe524`).

## Scope

In scope:

- `scripts/doctor.sh`: skip every file that the package's `.stow-local-ignore` excludes, with
  Stow's own matching rules, implemented in a short embedded `perl` call.
- Keep the current hard-coded `case` list as the fallback for a package without a
  `.stow-local-ignore`, so behaviour there is unchanged.
- `docs/guides/doctor.md` and its website copy `website/guides/doctor.md`: one sentence saying that
  files a package's `.stow-local-ignore` excludes are not counted. (Scope change during the build:
  the website copy carries the same paragraph, so it gets the same sentence.)
- `docs/plans/README.md`: add this plan to the index.

Out of scope:

- `~/.stow-global-ignore` and Stow's built-in defaults: no package relies on them. The fallback
  stays the current list.
- Any change to `stow/`, to `$HOME`, or to any other check.

## Tasks

1. **Add an ignore filter.** In `scripts/doctor.sh`, before the `while read` loop of each package,
   when `"$pkg_dir/.stow-local-ignore"` exists, filter the `find "$pkg_dir" -type f` output through a
   `perl` one-off that reads the ignore file with Stow's rules (Assumptions) and prints only the paths
   Stow would link. A path is dropped when it, or any of its parent directories relative to the
   package, matches. Without an ignore file, keep the `find` output and the existing `case` list as
   they are.
   Result: on this machine `codex` counts 1 managed file (the theme).
2. **Keep the `case` list for the fallback only.** It still skips `README.md`, `.stow-local-ignore`,
   `*.example` and `tests/*` for a package with no ignore file.
3. **Document.** Add to the "not linked" entry of `docs/guides/doctor.md` and `website/guides/doctor.md`: "Files a package's
   `.stow-local-ignore` excludes are not counted, as Stow never links them."
4. **Index.** Add row 0043 to `docs/plans/README.md`.

## Files affected

- Modified: `scripts/doctor.sh`, `docs/guides/doctor.md`, `website/guides/doctor.md`,
  `docs/plans/README.md`.
- Created: this plan; the plan and implementation review reports under `docs/reviews/`.
- Deleted: none.

## Validation

Read-only, from the worktree:

1. `bash -n scripts/doctor.sh`: no syntax error.
2. `shellcheck scripts/doctor.sh`, if installed: no new finding.
3. `task doctor`: `PASS: codex (1/1 linked)`; every other package's result and count is the same
   as before the change (compare against a run of the unchanged script from `~/works/dotfiles`).
4. A matching check for each package: for every package, the number of managed files the doctor
   counts equals the number of `LINK:` lines that
   `stow --dir=stow/<area> --target=<empty temp dir> --no-folding --simulate -v <pkg>` prints.
   The temp directory is created under `mktemp -d` and removed afterwards; nothing in `$HOME`
   changes.
5. The existing CI checks pass on the pull request.

## Rollback

Revert the commit on the branch, or close the pull request. Nothing outside the repository changes:
the doctor is read-only.

## Commands

- `git -C ~/works/dotfiles.doctor-stow-ignore add <the files above>` and one
  `fix(doctor): honour each package's .stow-local-ignore` commit.
- Push the branch and open a pull request only after the user approves the commit.
