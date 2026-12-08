-- Cmd+L: lazygit in a floating pane, in the focused terminal's directory.
rex.action{
  name  = "lazygit",
  title = "Open lazygit",
  run   = function(ctx)
    local pwd = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
    local cwd = pwd and pwd.pwd and pwd.pwd
      :gsub("^file://[^/]*", "")
      :gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
    local layer, err = rex.session.new_layer{
      bounds = { 0.05, 0.05, 0.9, 0.9 },
      focus  = true,
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        -- zsh4humans skips .zshrc for non-interactive zsh, so Homebrew isn't on PATH
        options = { command = { "lazygit" }, path_prepend = { "/opt/homebrew/bin" }, cwd = cwd },
      },
    }
    if err ~= nil then error(err, 0) end
    return layer
  end,
}

rex.bind("cmd+l", "lazygit")
rex.bind("cmd+g", "client.find.next")

-- >>> leaf >>>
-- Managed by `leaf rex install`; `leaf rex uninstall` removes it.
-- plugin: f49552ee7f638a32
dofile("/Users/topone/.config/rex/plugins/leaf/init.lua").setup({ bin = { "/Users/topone/.local/bin/leaf" } })
-- open: document classic simulator
-- <<< leaf <<<

-- Leaf shortcuts
rex.bind("ctrl+cmd+p", "leaf_simulator")       -- phone
rex.bind("ctrl+cmd+o", "leaf_open")            -- document
rex.bind("ctrl+cmd+b", "leaf_browser")         -- browser
rex.bind("ctrl+cmd+w", "leaf_board")           -- whiteboard
rex.bind("ctrl+cmd+r", "leaf_review_changes")  -- review changes

-- Pane focus. Bound here so leaf's phone pane sees them in `rex keymap --json`
-- and hands them to Rex instead of typing them into the iPhone.
rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+l", "pane.focus.right")
