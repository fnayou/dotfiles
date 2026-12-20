# Decisions

This directory stores ADR-style (Architecture Decision Record) documents for this dotfiles repository.

## Purpose

Decision records capture **important technical choices** made during the evolution of the repository — with context, rationale, and consequences.

Every significant decision that is not obvious from the code or structure should have a record here.

## Structure of a decision record

Each decision record must include:

- **Context** — what situation led to this decision.
- **Decision** — what was decided.
- **Consequences** — what changes as a result; what tradeoffs were accepted.
- **Status** — current state of the decision.

## Naming convention

Use numbered filenames in sequence:

```
0001-use-agents-md-as-operating-contract.md
0002-use-stow-package-based-layout.md
0003-separate-macos-arch-stow-packages.md
```

## When to write a decision record

- A structural choice was made that future contributors (or future sessions) need to understand.
- A non-obvious tradeoff was accepted.
- A convention was established that must be followed consistently.
- An earlier decision was revisited and changed.

## Status values

- **Proposed** — decision is under discussion.
- **Accepted** — decision is in effect.
- **Deprecated** — decision is no longer in effect but not yet replaced.
- **Superseded by [number]** — replaced by a newer decision record.

## Template

```markdown
# Decision: [Title]

**Number:** 0001
**Date:** YYYY-MM-DD
**Status:** Accepted

## Context

[What situation, constraint, or question led to this decision]

## Decision

[What was decided — be explicit]

## Consequences

[What changes as a result; tradeoffs accepted]
```

---

## Index

| Number | Title | Status |
|---|---|---|
| [0001](0001-platform-first-stow-layout.md) | Platform-first Stow layout | Accepted |
| [0002](0002-go-task-as-task-runner.md) | Go-task as task runner | Accepted |
| [0003](0003-example-files-for-sensitive-config.md) | `.example` files for sensitive config | Accepted |
| [0004](0004-xdg-mixed-mode-adoption.md) | XDG mixed-mode adoption | Accepted |
| [0005](0005-ssh-config-out-of-scope.md) | SSH config out of scope | Accepted |
| [0006](0006-git-config-templates-only.md) | Git config templates only | Accepted |
| [0007](0007-homebrew-split-brewfiles.md) | Homebrew split Brewfiles | Superseded by 0045 |
| [0008](0008-minimal-github-actions-ci.md) | Minimal GitHub Actions CI | Accepted |
| [0009](0009-foundation-taskfile-no-install-tasks.md) | Foundation Taskfile — no install tasks | Accepted |
| [0010](0010-packages-dir-deferred.md) | Packages directory deferred | Accepted |
| [0011](0011-task-dry-run-single-package-var.md) | Task dry-run single package var | Superseded by 0012 |
| [0012](0012-use-area-and-package-for-stow-task-interface.md) | Use AREA and PACKAGE for Stow task interface | Accepted |
| [0013](0013-include-based-git-config-strategy.md) | Include-based Git config strategy | Superseded in part by 0030 |
| [0014](0014-gitconfig-common-filename.md) | `.gitconfig.common` filename | Superseded by 0030 |
| [0015](0015-git-credential-helpers-deferred.md) | Git credential helpers deferred | Accepted |
| [0016](0016-zsh-common-package-runtime-os-detection.md) | Zsh files in `stow/common/zsh/` with runtime OS detection | Accepted |
| [0017](0017-use-fake-home-for-stow-validation.md) | Use fake home for Stow validation | Accepted |
| [0018](0018-brewfile-categories-evolving-per-prd.md) | Brewfile categories evolving per PRD | Superseded by 0045 |
| [0019](0019-deps-taskfile-tasks-non-mutating.md) | `deps:` Taskfile tasks are non-mutating | Accepted |
| [0020](0020-zinit-manual-clone-never-auto-cloned.md) | Zinit manual clone, never auto-cloned | Accepted |
| [0021](0021-zsh-activation-include-block-and-index-entrypoint.md) | Zsh activation include block + `index.zsh` entry point | Accepted |
| [0022](0022-zsh-migration-model-4-start-model-3-target.md) | Zsh migration: Model 4 start, Model 3 target | Accepted |
| [0023](0023-zsh-local-override-slot.md) | `local.zsh` git-ignored last-sourced override slot | Accepted |
| [0024](0024-use-no-folding-for-zsh-package.md) | Use GNU Stow `--no-folding` for the zsh package | Accepted |
| [0025](0025-managed-zsh-files-git-ignored-linked-by-presence.md) | Managed zsh real files are linked by Stow from physical presence while staying git-ignored | Accepted |
| [0026](0026-local-zsh-real-file-outside-repo-never-symlinked.md) | `local.zsh` is a real, unversioned file outside the repo, never symlinked | Accepted |
| [0027](0027-zshrc-stays-unmanaged-no-folding-migration-does-not-touch-it.md) | `~/.zshrc` stays unmanaged; `--no-folding` migration does not touch it | Accepted |
| [0028](0028-require-human-setup-guides-for-manually-activated-packages.md) | Require human setup guides for manually-activated packages | Accepted |
| [0029](0029-shared-index-zsh-tracked-with-real-content.md) | `shared.zsh` and `index.zsh` tracked with real safe content | Accepted |
| [0030](0030-xdg-style-git-config-layout.md) | XDG-style Git config layout (`~/.config/git/`) | Accepted |
| [0031](0031-git-aliases-separate-file.md) | Git aliases extracted to a separate `aliases` file | Accepted |
| [0032](0032-git-bootstrap-taskfile-tasks.md) | `git:bootstrap` and `git:bootstrap:dry-run` as first mutating Taskfile tasks | Accepted |
| [0033](0033-shared-zsh-content-scope.md) | `shared.zsh` content scope | Accepted |
| [0034](0034-platform-layers-runtime-selected.md) | `macos.zsh` and `arch.zsh` as runtime-selected platform layers | Accepted |
| [0035](0035-omp-zsh-double-guarded-prompt-file.md) | `omp.zsh` as standalone double-guarded prompt file | Accepted |
| [0036](0036-local-zsh-created-by-editor-not-example.md) | `local.zsh` created directly by user, not copied from `.example` | Superseded by 0064 |
| [0037](0037-extended-aliases-excluded-from-examples.md) | Extended aliases excluded from committed `.example` files | Superseded by 0044 |
| [0038](0038-histfile-at-home-not-xdg.md) | `HISTFILE` at `$HOME/.zsh_history`, not XDG | Accepted |
| [0039](0039-completion-guard-avoid-double-compinit.md) | Completion guard — avoid double `compinit` when Zinit is present | Superseded by 0046 |
| [0040](0040-fzf-zsh-integration-method.md) | `fzf --zsh` as the fzf integration method | Accepted |
| [0041](0041-zoxide-init-without-cmd-override.md) | `zoxide init zsh` without `--cmd` override | Superseded by 0047 |
| [0042](0042-eza-minimal-alias-only.md) | Minimal `ls='eza'` alias only in committed template | Superseded by 0044 |
| [0043](0043-zsh-bootstrap-taskfile-tasks.md) | `zsh:bootstrap` and `zsh:bootstrap:dry-run` as mutating Taskfile tasks for zsh | Accepted |
| [0044](0044-personal-preferences-in-committed-zsh-files.md) | Personal preferences permitted in committed managed zsh files | Accepted |
| [0045](0045-cross-platform-packages-flat-brewfile.md) | Cross-platform packages — single Brewfile and Arch package list | Accepted |
| [0046](0046-compinit-unconditional-zinit-light-mode.md) | `compinit` runs unconditionally — Zinit guard removed (light mode) | Superseded by 0049 |
| [0047](0047-zoxide-init-with-cmd-cd.md) | `zoxide init zsh` with `--cmd cd` override | Accepted |
| [0048](0048-status-blocks-kept-in-sync-with-repo-state.md) | Status blocks in `AGENTS.md`/`CLAUDE.md` kept in sync with repo state | Accepted |
| [0049](0049-compinit-moves-to-plugins-for-fzf-tab-order.md) | `compinit` moves into `plugins.zsh` for correct fzf-tab load order | Accepted |
| [0050](0050-os-maintenance-single-script.md) | OS maintenance is one detecting script, not per-OS files | Accepted |
| [0051](0051-os-maintenance-task-only-interface.md) | OS maintenance exposed via `task` only; zsh wrapper deferred | Accepted |
| [0052](0052-os-maintenance-mutating-tasks-lift-adr-0009.md) | OS maintenance Taskfile tasks may mutate — lifts the ADR-0009 ban for this feature | Accepted |
| [0053](0053-debian-added-as-third-supported-platform.md) | Debian added as a third supported platform | Accepted |
| [0054](0054-example-templates-excluded-from-stow.md) | `local.zsh.example` and `zshrc.example` excluded from stow | Accepted |
| [0055](0055-git-cliff-changelog-generation.md) | Changelog generated from Conventional Commits via git-cliff (CalVer) | Accepted |
| [0056](0056-caveman-segment-lives-in-dotfiles-not-in-the-plugin.md) | The caveman status line segment lives in dotfiles, not in the plugin | Accepted |
| [0057](0057-session-savings-derived-from-transcript-path.md) | Session savings derived from `transcript_path`, not from caveman's history | Accepted (amended by 0066) |
| [0058](0058-repository-savings-use-a-statusline-owned-ledger.md) | Repository savings use a status-line-owned ledger | Accepted |
| [0059](0059-project-identity-prefers-git-remote-over-path.md) | Project identity prefers the git remote, falling back to canonical paths | Accepted |
| [0060](0060-caveman-global-mode-flag-limitation-accepted.md) | Caveman's global mode flag is a known limitation, accepted as-is | Accepted |
| [0061](0061-cloudflare-speed-cli-for-cli-speed-tests.md) | cloudflare-speed-cli for CLI speed tests, wired through the zsh layer | Accepted |
| [0062](0062-path-affecting-setup-belongs-in-zshrc-above-the-managed-block.md) | `PATH`/`FPATH` setup belongs in `~/.zshrc` above the managed block, not in `local.zsh` | Accepted |
| [0063](0063-machine-health-check-is-a-read-only-offline-task.md) | Machine health verification is a read-only, offline `task doctor` | Accepted |
| [0064](0064-local-zsh-example-exists-and-agents-never-create-local-zsh.md) | `local.zsh.example` exists for humans; agents never create `local.zsh` | Accepted |
| [0065](0065-provisioning-runs-lift-the-agents-md-section-8-stow-ban.md) | Operator-initiated provisioning runs lift the `AGENTS.md` §8 stow ban | Accepted |
| [0066](0066-caveman-seam-detected-by-capability-not-version.md) | The caveman seam is detected by capability, not by version | Accepted |
| [0067](0067-codex-config-boundary-and-statusline-savings.md) | Codex config boundary and status line savings | Accepted |
| [0068](0068-macchiato-blue-palette-source-of-truth.md) | Macchiato blue palette source of truth | Accepted |
| [0080](0080-agent-token-tooling-and-shared-skills-directory.md) | Agent token tooling installed per-tool; skills through the shared `~/.agents` directory | Accepted |
| [0081](0081-terminal-app-profile-deployed-by-task-not-stow.md) | Terminal.app profile deployed by a Task, not by Stow | Accepted |
| [0082](0082-generated-art-with-svg-png-sidecars.md) | Generated art with SVG and PNG sidecars, checked in CI, reminded locally | Accepted |
| [0083](0083-github-community-standards-files.md) | GitHub community standards files | Accepted |
| [0084](0084-project-presentation-and-zensical-site.md) | Rebuild public site with Zensical and shared brand sources | Accepted |
| [0085](0085-square-png-for-zensical-header-icon.md) | Use a standalone square PNG for the Zensical header icon | Accepted |
| [0086](0086-rex-theme-imported-manually.md) | Rex theme tracked as an import source and activated by hand | Accepted |
| [0087](0087-fzf-history-delete-ctrl-x-exclude.md) | Delete fzf Ctrl+R history entries with `ctrl-x` and `exclude` | Accepted |
| [0088](0088-pi-agent-zsh-completion.md) | Author a read-only zsh completion for the pi CLI | Accepted |
| [0089](0089-herdr-worktrunk-keys.md) | Herdr Worktrunk and workspace keybindings | Accepted |
| [0090](0090-rex-init-lua-stowed.md) | Rex `init.lua` is tracked and stowed | Accepted |
