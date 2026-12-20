-- Migrated from Herdr, Ghostty and Alacritty: Rex defaults plus the unbound
-- actions below. Modifier ladder: cmd = pane, shift+cmd = tab, alt+cmd = session.

-- Sessions
rex.bind("alt+cmd+]", "session.next")
rex.bind("alt+cmd+[", "session.previous")
rex.bind("alt+cmd+r", "session.rename")

-- Tabs
rex.bind("shift+cmd+r", "client.tab.rename")

-- Panes: resize and balance
rex.bind("ctrl+cmd+left",  "pane.resize", { direction = "left" })
rex.bind("ctrl+cmd+right", "pane.resize", { direction = "right" })
rex.bind("ctrl+cmd+up",    "pane.resize", { direction = "up" })
rex.bind("ctrl+cmd+down",  "pane.resize", { direction = "down" })
rex.bind("ctrl+cmd+=",     "pane.balance")

-- Hosts
rex.bind("shift+cmd+h", "client.host.switch")

-- Config
rex.bind("alt+cmd+,", "client.config.reload")

-- Help: shortcuts editor (cmd+/ is the app's sidebar toggle)
rex.bind("shift+cmd+/", "client.shortcuts.edit")
