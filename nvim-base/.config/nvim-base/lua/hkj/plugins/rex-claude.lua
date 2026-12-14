-- :claude (or :Claude) opens Claude Code in a Rex pane to the right of nvim, unless the
-- current Rex tab already has a pane running claude.
-- <leader>cc types an @file#Lstart-end reference to the selected lines (or the current
-- line) into that pane's input and focuses it, so a question can follow.

local rex = require("hkj.rex")

local CLAUDE_PROCESS = "claude"
local PANE_RATIO = 25

local function current_rex_block(action)
  local nvim_block = vim.env.REX_BLOCK
  if not nvim_block then
    vim.notify(action .. " needs nvim to run inside a Rex pane", vim.log.levels.ERROR)
  end
  return nvim_block
end

local function open_claude()
  local nvim_block = current_rex_block(":claude")
  if not nvim_block then
    return
  end

  local existing, err = rex.find_pane_running(nvim_block, CLAUDE_PROCESS)
  if err then
    vim.notify("Could not list Rex panes: " .. err, vim.log.levels.ERROR)
    return
  end
  if existing then
    vim.notify("Claude is already open in this tab")
    return
  end

  local placement, place_err = rex.tab_anchor(nvim_block)
  if not placement then
    vim.notify("Could not read the Rex layout: " .. place_err, vim.log.levels.ERROR)
    return
  end

  -- Anchoring the tab's top split (rather than nvim's own pane) makes Claude span the
  -- full height even when nvim shares its column with other panes.
  local _, split_err = rex.run_json({
    "api", "call", "session.new_split", vim.json.encode({
      session_id = placement.session_id,
      anchor_id = placement.anchor_id,
      direction = "horizontal",
      side = "after",
      ratio = 1 - PANE_RATIO / 100,
      focus = true,
      layout = {
        block = {
          flavor = "com.superlogical.terminal.shell",
          label = "claude",
          options = { command = { CLAUDE_PROCESS }, cwd = vim.fn.getcwd() },
        },
      },
    }),
  })
  if split_err then
    vim.notify("Could not open Claude pane: " .. split_err, vim.log.levels.ERROR)
  end
end

-- In visual mode the '< and '> marks are only set after leaving it, so read the
-- selection from the cursor and the "v" anchor instead.
local function selected_line_range()
  local cursor_line, anchor_line = vim.fn.line("."), vim.fn.line("v")
  return math.min(cursor_line, anchor_line), math.max(cursor_line, anchor_line)
end

-- Claude resolves relative paths against its own working directory, not nvim's.
local function path_for_claude(file, claude_cwd)
  return claude_cwd and vim.fs.relpath(claude_cwd, file) or file
end

local function file_reference(path, first_line, last_line)
  local lines = first_line == last_line and ("L" .. first_line) or ("L" .. first_line .. "-" .. last_line)
  -- The trailing space lets the question be typed straight after the reference.
  return "@" .. path .. "#" .. lines .. " "
end

local function exit_visual_mode()
  if vim.fn.mode():match("^[vV\22]") then
    vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
  end
end

local function send_selection_to_claude()
  local nvim_block = current_rex_block("Sending to Claude")
  if not nvim_block then
    return
  end

  local file = vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype ~= "" or file == "" then
    vim.notify("Only lines from a file can be sent to Claude", vim.log.levels.ERROR)
    return
  end

  local first_line, last_line = selected_line_range()
  exit_visual_mode()

  local claude, err = rex.find_pane_running(nvim_block, CLAUDE_PROCESS)
  if err then
    vim.notify("Could not list Rex panes: " .. err, vim.log.levels.ERROR)
    return
  end
  if not claude then
    vim.notify("No Claude pane in this tab, run :claude first", vim.log.levels.WARN)
    return
  end

  if vim.bo.modified then
    vim.notify("Buffer has unsaved changes; Claude reads the file on disk", vim.log.levels.WARN)
  end

  local reference = file_reference(path_for_claude(file, claude.process.cwd), first_line, last_line)
  local _, write_err = rex.run({
    "block", "call", "-b", claude.block_id, "write", vim.json.encode({ data = reference }),
  })
  if write_err then
    vim.notify("Could not send to Claude: " .. write_err, vim.log.levels.ERROR)
    return
  end

  local _, focus_err = rex.run({ "focus", claude.block_id })
  if focus_err then
    vim.notify("Could not focus Claude pane: " .. focus_err, vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_user_command("Claude", open_claude, { desc = "Open Claude Code in a Rex pane on the right" })
rex.lowercase_alias("claude", "Claude")

vim.keymap.set({ "n", "x" }, "<leader>cc", send_selection_to_claude, { desc = "Send lines to Claude" })
