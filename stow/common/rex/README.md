# rex

[Rex](https://www.superlogical.com/rex/) terminal config (preview). Holds the tracked `init.lua` keybindings and one Ghostty-format theme file that the user imports into Rex by hand.

## What it provides

- Keybindings for pane, tab and session actions, read by the Rex server.
- Catppuccin Macchiato palette with a blue `#8aadf4` accent (cursor, selection, blue ANSI slots).

## Files

| File | Stowed to | Purpose |
|---|---|---|
| `.config/rex/init.lua` | `~/.config/rex/init.lua` | Keybindings, read by the Rex server; `cmd` bindings are for the macOS client. |
| `.config/rex/themes/catppuccin-macchiato-blue` | `~/.config/rex/themes/catppuccin-macchiato-blue` | Theme import source. Rex does not read this path on its own. |

## Activation

`init.lua` is stowed (section 7 of the guide) and read by the Rex server; run `rex config reload` after edits. The theme is still imported by hand (ADR 0086): Rex keeps imported themes in its app preferences and has no `init.lua` theme key.

See [Rex Package Setup Guide](../../../docs/guides/rex-setup.md) for the stow migration, changing keybindings, rollback and accent steps.
