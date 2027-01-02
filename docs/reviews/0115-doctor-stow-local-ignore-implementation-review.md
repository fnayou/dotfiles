# Review: Doctor Honours Each Package's `.stow-local-ignore`

**Number:** 0115
**Date:** 2027-01-02
**Plan:** [0043](../plans/0043-doctor-honours-stow-local-ignore.md)
**Reviewer:** the Claude Code session that built the change (not an independent reviewer)

## Summary

Reviewed the implementation of Plan 0043, Doctor Honours Each Package's `.stow-local-ignore`.
Changed: `scripts/doctor.sh` (new `list_stowable` function; the fixed skip list now applies only to a
package without `.stow-local-ignore`), `docs/guides/doctor.md` and `website/guides/doctor.md` (one
sentence each), `docs/plans/README.md` (index row). The website copy was added to the plan's scope
during the build, and the plan records that change.

Checks run:

- `bash -n scripts/doctor.sh`: no error. `shellcheck` is not installed on the machine, so that
  check did not run.
- Doctor before and after, against the live links of the main checkout: the only result changes are
  `FAIL: codex — 1 of 2 file(s) not linked` to `PASS: codex (1/1 linked)`, and
  `SKIP: macos/terminal (not stowed — 1 file(s) available)` to
  `SKIP: macos/terminal (no stowable files)`. The second is correct: that package's ignore file
  excludes its only file, which `task terminal:sync` deploys instead.
- For all 15 packages, the number of files the doctor counts equals the number of `LINK:` lines of
  `stow --simulate -v` into an empty temporary directory (removed afterwards).
- `git diff --check` and `task check:decisions`: pass.
- `task docs:check` did not run: `zensical` is not installed on the machine. CI builds the site.

## Blocking Issues

- None.

## Non-Blocking Suggestions

- `~/.stow-global-ignore` and Stow's built-in defaults are not modelled. No package needs them today:
  every package has its own `.stow-local-ignore`.
- The plans index in `docs/plans/README.md` stops at 0037 before this change; rows 0038 to 0042 are
  missing. That is outside this plan's scope.

## Safety Verdict

PASS — the doctor stays read-only. The new code reads the ignore file and the file list only. The
validation wrote nothing in `$HOME`; the Stow dry runs targeted a temporary directory.

## Privacy Verdict

PASS — no secrets, hostnames or machine-specific paths in the changed files.

## Documentation Verdict

PASS — both guide copies carry the same new sentence, the plan records the scope change, and the
plan index lists Plan 0043.

## Cross-Platform Verdict

PASS — the filter uses `find`, `sort` and `perl`, all present wherever GNU Stow runs (Stow is a Perl
program), on macOS, Arch and Debian. It has been run on macOS only.

## Recommended Next Action

Plan 0043 may be marked Complete. Proceed to user review before commit.
