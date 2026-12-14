-- :spf (or :Spf) opens the superfile file manager in a floating Rex pane over nvim's
-- tab, starting in nvim's working directory. Quitting superfile closes the float.

local rex = require("hkj.rex")

local SUPERFILE_COMMAND = "spf"
-- Where the float sits, as [x, y, w, h] fractions of the Rex tab.
local FLOAT_BOUNDS = { 0.1, 0.1, 0.8, 0.8 }

local function floating_superfile_layout()
  return {
    block = {
      flavor = "com.superlogical.terminal.shell",
      label = "superfile",
      options = {
        cwd = vim.fn.getcwd(),
        command = { SUPERFILE_COMMAND },
      },
    },
  }
end

local function open_superfile()
  local nvim_block = vim.env.REX_BLOCK
  if not nvim_block then
    vim.notify(":spf needs nvim to run inside a Rex pane", vim.log.levels.ERROR)
    return
  end

  local blocks, err = rex.list_blocks()
  if not blocks then
    vim.notify("Could not list Rex panes: " .. err, vim.log.levels.ERROR)
    return
  end

  local request = vim.json.encode({
    window_id = rex.window_of(nvim_block, blocks),
    bounds = FLOAT_BOUNDS,
    focus = true,
    layout = floating_superfile_layout(),
  })
  local _, float_err = rex.run({ "api", "call", "-s", nvim_block, "session.new_layer", request })
  if float_err then
    vim.notify("Could not open superfile pane: " .. float_err, vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_user_command("Spf", open_superfile, { desc = "Open superfile in a floating Rex pane" })
rex.lowercase_alias("spf", "Spf")
