-- Helpers for driving the Rex terminal multiplexer from nvim through its CLI.

local M = {}

function M.run(args)
  local result = vim.system(vim.list_extend({ "rex" }, args), { text = true }):wait()
  if result.code ~= 0 then
    return nil, vim.trim(result.stderr ~= "" and result.stderr or result.stdout)
  end
  return result.stdout
end

function M.run_json(args)
  local output, err = M.run(args)
  if not output then
    return nil, err
  end
  local ok, decoded = pcall(vim.json.decode, output)
  if not ok then
    return nil, "unexpected output from rex " .. args[1]
  end
  return decoded
end

function M.list_blocks()
  local listing, err = M.run_json({ "block", "ls", "--json", "--short=false" })
  if not listing then
    return nil, err
  end
  return listing.blocks
end

function M.window_of(block_id, blocks)
  for _, block in ipairs(blocks) do
    if block.block_id == block_id then
      return block.window_id
    end
  end
end

local function foreground_process(block_id)
  local process = M.run_json({ "block", "call", "-b", block_id, "process" })
  return process and process.foreground
end

-- Finds another pane in from_block's Rex tab whose foreground program is process_name.
-- Returns { block_id, process } where process includes the program's cwd.
function M.find_pane_running(from_block, process_name)
  local blocks, err = M.list_blocks()
  if not blocks then
    return nil, err
  end
  local window_id = M.window_of(from_block, blocks)
  for _, block in ipairs(blocks) do
    if block.window_id == window_id and block.block_id ~= from_block then
      local process = foreground_process(block.block_id)
      if process and process.name == process_name then
        return { block_id = block.block_id, process = process }
      end
    end
  end
end

-- Returns { session_id, anchor_id } where anchor_id is the top split of block_id's tiled
-- layer, so a split anchored there spans the whole tab. A layer holding only block_id
-- has no split, so block_id itself is the anchor.
function M.tab_anchor(block_id)
  local info, err = M.run_json({ "block", "inspect", block_id, "--json" })
  if not info then
    return nil, err
  end
  local session_id, window_id = info.session_id, info.block.window_id
  local view, view_err = M.run_json({
    "api", "call", "session.view", vim.json.encode({ session_id = session_id }),
  })
  if not view then
    return nil, view_err
  end
  for _, window in ipairs(view.windows or {}) do
    if window.window_id == window_id then
      for _, layer in ipairs(window.layers or {}) do
        if layer.kind == "tiled" and layer.layout and layer.layout.split then
          return { session_id = session_id, anchor_id = layer.layout.split.split_id }
        end
      end
    end
  end
  return { session_id = session_id, anchor_id = block_id }
end

-- Neovim requires user commands to start with an uppercase letter, so this lets
-- :name expand to :Command when it is the whole command line.
function M.lowercase_alias(name, command)
  vim.keymap.set("ca", name, function()
    return vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == name and command or name
  end, { expr = true, desc = "Expand :" .. name .. " to :" .. command })
end

return M
