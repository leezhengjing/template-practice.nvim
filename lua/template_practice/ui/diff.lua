local utils = require("template_practice.utils")

local M = {}

--- Show comparison between user buffer and reference template
---@param user_buf integer
---@param template table
---@param elapsed_seconds integer
---@param on_continue? fun()
function M.show_comparison(user_buf, template, elapsed_seconds, on_continue)
  local user_lines = vim.api.nvim_buf_get_lines(user_buf, 0, -1, false)
  local ref_lines = vim.split(template.solution:gsub("\r\n", "\n"), "\n")

  -- Calculate score
  local pct, matches, total = utils.calculate_similarity(user_lines, ref_lines)
  local time_str = utils.format_time(elapsed_seconds)

  -- 1. Create a notification / float banner
  local banner_lines = {
    string.format(" ⏱️  Time Elapsed : %s", time_str),
    string.format(" 🎯 Match Score  : %d%% (%d / %d lines)", pct, matches, total),
    "",
    " [q] Close diff & finish    [c] Continue practicing    [y] Copy solution",
  }

  local width = 68
  local height = #banner_lines
  local banner_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(banner_buf, 0, -1, false, banner_lines)
  vim.bo[banner_buf].buftype = "nofile"
  vim.bo[banner_buf].bufhidden = "wipe"
  vim.bo[banner_buf].modifiable = false

  local banner_win = vim.api.nvim_open_win(banner_buf, false, {
    relative = "editor",
    width = width,
    height = height,
    row = 2,
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
    title = string.format(" 🏁 Submission: %s ", template.name),
    title_pos = "center",
  })

  -- 2. Open reference buffer in a vertical split next to user buffer
  -- Make sure user window is active
  local user_win = vim.fn.bufwinid(user_buf)
  if user_win ~= -1 then
    vim.api.nvim_set_current_win(user_win)
  end

  -- Enable diff on user window
  vim.cmd("diffthis")

  -- Create reference scratch buffer
  local ref_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(ref_buf, 0, -1, false, ref_lines)
  vim.bo[ref_buf].buftype = "nofile"
  vim.bo[ref_buf].bufhidden = "wipe"
  vim.bo[ref_buf].filetype = template.filetype or "cpp"
  vim.api.nvim_buf_set_name(ref_buf, "[Reference] " .. template.name)
  vim.bo[ref_buf].modifiable = false

  -- Vertical split for reference
  vim.cmd("rightbelow vsplit")
  local ref_win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(ref_win, ref_buf)
  vim.cmd("diffthis")

  local function close_diff()
    if vim.api.nvim_win_is_valid(banner_win) then
      vim.api.nvim_win_close(banner_win, true)
    end
    if vim.api.nvim_win_is_valid(ref_win) then
      vim.api.nvim_win_close(ref_win, true)
    end
    if vim.api.nvim_win_is_valid(user_win) then
      vim.api.nvim_set_current_win(user_win)
      vim.cmd("diffoff!")
    end
  end

  -- Keybindings inside ref_buf and user_buf
  local function set_diff_keys(b)
    vim.keymap.set("n", "q", function()
      close_diff()
    end, { buffer = b, silent = true, desc = "Close diff view" })

    vim.keymap.set("n", "c", function()
      close_diff()
      if on_continue then
        on_continue()
      end
    end, { buffer = b, silent = true, desc = "Continue practicing" })

    vim.keymap.set("n", "y", function()
      vim.fn.setreg("+", template.solution)
      vim.notify("Copied reference solution to clipboard!", vim.log.levels.INFO)
    end, { buffer = b, silent = true, desc = "Copy reference solution" })
  end

  set_diff_keys(ref_buf)
  set_diff_keys(user_buf)
  set_diff_keys(banner_buf)
end

--- Peek at reference solution in a floating popup window without ending practice
---@param template table
function M.peek_solution(template)
  local width = math.floor(vim.o.columns * 0.75)
  local height = math.floor(vim.o.lines * 0.75)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  local lines = vim.split(template.solution:gsub("\r\n", "\n"), "\n")
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].filetype = template.filetype or "cpp"
  vim.bo[buf].modifiable = false

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = string.format(" 🔍 Solution Peek: %s (press q to close) ", template.name),
    title_pos = "center",
  })

  vim.keymap.set("n", "q", function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end, { buffer = buf, silent = true })

  vim.keymap.set("n", "<Esc>", function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end, { buffer = buf, silent = true })
end

return M
