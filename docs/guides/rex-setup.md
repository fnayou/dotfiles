# Rex Package Setup Guide

This guide explains how to give [Rex](https://www.superlogical.com/rex/) the Catppuccin Macchiato theme with a blue accent and the tracked `init.lua` keybindings. It is written for a human user, not for implementation agents.

Rex is a preview. Setting names, action names and where Rex stores themes can change between builds. This guide was written against **Rex 1.0.0-preview.1** (commit `011a9bd`, API revision 31) and **Rex Beta 0.1.0** on macOS.

---

## 1. What this package manages

The `stow/common/rex/` package holds two files:

| Repository file | Symlink at | Purpose |
|---|---|---|
| `stow/common/rex/.config/rex/init.lua` | `~/.config/rex/init.lua` | Keybindings, read by the Rex server at load |
| `stow/common/rex/.config/rex/themes/catppuccin-macchiato-blue` | `~/.config/rex/themes/catppuccin-macchiato-blue` | Ghostty-format theme: Catppuccin Macchiato palette, blue `#8aadf4` cursor and selection |

Rex reads `~/.config/rex/init.lua` automatically on server start and after `rex config reload`. Changes to it are picked up by stowing the package (section 7) and reloading.

Rex does not read the theme file by itself. Rex keeps imported themes in its own app preferences and has no `init.lua` setting for a theme, so the file is an **import source** (sections 4–6, ADR 0086).

The theme file is the same palette as `stow/common/ghostty/.config/ghostty/themes/catppuccin-macchiato` (ADR 0068). Only `cursor-color` and `selection-background` differ: blue instead of rosewater.

---

## 2. Platform notes

- [macOS] Rex runs on macOS here. The Settings paths below and Rex's preferences under `~/Library/` are macOS-only. Keybindings that use `cmd` are for the macOS client.
- [Arch] [Debian] Rex ships Linux packages, but this repository does not use Rex there. Both package files are platform-neutral.
- Installing Rex is out of scope for this guide.

---

## 3. Before you start

- Rex ships a migrated copy of the Ghostty `catppuccin-macchiato` theme on first launch if you use Ghostty. Keep it: it is your rollback target.
- Check the Rex build in **Settings > Developer > App Version**. This guide assumes `1.0.0-preview.1`.
- If `~/.config/rex/init.lua` is a real file (it is, before section 7), port your edits into the repository before stowing.

---

## 4. Import the theme

Pick one way. Both are run by you inside Rex. Nothing in this repository imports the theme for you.

### Option A: Settings

1. Open **Settings > Themes > Import Theme**.
2. Choose `stow/common/rex/.config/rex/themes/catppuccin-macchiato-blue` from your checkout of this repository, or `~/.config/rex/themes/catppuccin-macchiato-blue` if you stowed it (section 7).

### Option B: Command palette

1. Open the command palette and run **Import Theme File** (action `client.theme.import`).
2. Pick the same file when Rex asks for it (the action takes the file's absolute path).

Rex selects the theme right after the import. If you import the same file twice, Rex may keep both entries; delete the old one in **Settings > Themes** first.

---

## 5. Select the theme

Open **Settings > Themes > Dark Mode** and choose `catppuccin-macchiato-blue` as the dark theme. Leave the light theme alone: this package has no light variant.

---

## 6. Set the accent controls by hand

The theme file carries the accent in the cursor, the selection and the blue ANSI slots. Two Rex settings sit outside the theme and **cannot be tracked in this repository**:

| Setting | Menu path | Value |
|---|---|---|
| Highlight color | Settings > Interface > Active Pane | The blue palette swatch |
| Shell icon theme | Settings > Interface > Tabs | Use theme accent |

Optional: **Settings > Interface > Appearance > Tint with theme** applies the theme's colors to interface surfaces.

---

## 7. Stow the package (keybindings and theme)

Migrate from the real `init.lua` to the repository-tracked, stowed symlink. Each risky step is marked.

1. Check the live file matches the tracked copy (they must be identical):

```bash
diff ~/.config/rex/init.lua stow/common/rex/.config/rex/init.lua
```

   No output means identical. If it differs, your live file has changes the repository does not know — stop and port them into `stow/common/rex/.config/rex/init.lua` first.

2. Move the real file aside so Stow can create the symlink:

   ⚠️  MANUAL STEP — review before running
```bash
mv ~/.config/rex/init.lua ~/.config/rex/init.lua.pre-stow
```

3. Dry run, from the repository root:

```bash
stow --dir=stow/common --target="$HOME" --no-folding --simulate rex
```

   Expect exactly two `LINK:` lines — `.config/rex/init.lua` and `.config/rex/themes/catppuccin-macchiato-blue` — and no conflict. Exit code 0.

4. Install:

   ⚠️  MANUAL STEP — run only after reviewing the dry-run output
```bash
stow --dir=stow/common --target="$HOME" --no-folding rex
```

   **`--no-folding` is required** so `~/.config/rex` stays a real directory. **`stow --adopt` is forbidden.**

5. Validate and reload:

```bash
rex config check      # expect: bindings: 12
rex config reload
rex keymap            # expect: 12 bindings total
```

---

## 8. Changing keybindings

`~/.config/rex/init.lua` is the repository file (a symlink into `stow/common/rex/`), so edits apply to both at once:

1. Edit `stow/common/rex/.config/rex/init.lua` (or the symlink).
2. `rex config check` — fix any error it reports.
3. `rex config reload`.

Shortcuts you set with **Change Shortcut…** (or the shortcuts editor) live in Rex's app preferences, win over `init.lua`, and are **not tracked** in this repository (ADR 0090).

---

## 9. Check the result

- Background is the dark Macchiato base (`#24273a`), text is `#cad3f5`.
- The cursor and selection are blue, not rosewater.
- Blue in `ls`, git and prompt output matches your other terminals.
- The active pane edge is blue, and tab shell icons use the accent.
- `rex keymap` lists the bindings.

---

## 10. Rollback

1. Select the migrated `catppuccin-macchiato` theme (or any other) in **Settings > Themes > Dark Mode**.
2. Delete the `catppuccin-macchiato-blue` entry in **Settings > Themes**.
3. Put the two accent settings in section 6 back to your previous values.
4. If you stowed the package, dry-run the removal first:

```bash
stow --dir=stow/common --target="$HOME" --no-folding --simulate -D rex
```

   ⚠️  MANUAL STEP — run only after reviewing the dry-run output
```bash
stow --dir=stow/common --target="$HOME" --no-folding -D rex
```

5. Restore the real file:

   ⚠️  MANUAL STEP — review before running
```bash
mv ~/.config/rex/init.lua.pre-stow ~/.config/rex/init.lua
```

6. `rex config reload`.

---

## 11. After a Rex update

Re-check the menu paths in section 6 and the import step. If Rex adds a theme folder or an `init.lua` theme key, the setup can become automatic; see ADR 0086 for why the theme import is manual today.

Also confirm the stowed symlink survived the update:

```bash
ls -l ~/.config/rex/init.lua
```

It must still be a symlink into the repository. If a Rex update or an onboarding run replaced it with a real file, diff it against `stow/common/rex/.config/rex/init.lua`, port any new changes into the repository, and re-stow (section 7).
