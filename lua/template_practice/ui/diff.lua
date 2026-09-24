local utils = require("template_practice.utils")

local M = {}

--- Show scorecard and comparison between user buffer and reference template
---@param user_buf integer
---@param template table
---@param elapsed_seconds integer
---@param on_continue? fun()
function M.show_comparison(user_buf, template, elapsed_seconds, on_continue)
  local user_lines = vim.api.nvim_buf_get_lines(user_buf, 0, -1, false)
  local ref_lines = vim.split(template.solution:gsub("\r\n", "\n"), "\n")

  -- Calculate detailed score report
  local score = utils.evaluate_score(user_lines, ref_lines, elapsed_seconds, template.target_seconds)

  -- Create reference buffer
  local ref_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(ref_buf, 0, -1, false, ref_lines)
  vim.bo[ref_buf].buftype = "nofile"
  vim.bo[ref_buf].bufhidden = "wipe"
  vim.bo[ref_buf].filetype = template.filetype or "cpp"
  pcall(vim.api.nvim_buf_set_name, ref_buf, "[Reference] " .. template.name)
  vim.bo[ref_buf].modifiable = false

  -- Prepare Scorecard Modal lines
  local card_lines = {
    "",
    string.format("  🎯  Template    : %s", template.name),
    string.format("  ⭐  Evaluation  : %s", score.grade_icon),
    string.format("  📊  Similarity  : %d%% (%d / %d lines matching)", score.pct, score.matches, score.total),
    string.format("  ⏱️   Time Spent  : %s  (Target: %s)  %s", score.time_str, score.target_str, score.speed_icon),
    "",
    "  💬  Feedback    : " .. score.feedback,
    "",
    "  ──────────────────────────────────────────────────────────────────────────",
    "   [d] / <CR> Open Diff View     [c] Continue Practicing",
    "   [y] Copy Solution             [q] Finish & Close",
    "",
  }

  local width = 76
  local height = #card_lines
  local card_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(card_buf, 0, -1, false, card_lines)
  vim.bo[card_buf].buftype = "nofile"
  vim.bo[card_buf].bufhidden = "wipe"
  vim.bo[card_buf].modifiable = false

  local row = math.max(1, math.floor((vim.o.lines - height) / 2) - 4)
  local col = math.floor((vim.o.columns - width) / 2)

  local card_win = vim.api.nvim_open_win(card_buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = " 🏆 Practice Scorecard ",
    title_pos = "center",
  })

  local diff_opened = false
  local diffbandit_session = nil
  local ref_win = nil
  local user_win = vim.fn.bufwinid(user_buf)

  local function close_card()
    if vim.api.nvim_win_is_valid(card_win) then
      vim.api.nvim_win_close(card_win, true)
    end
  end

  local function open_diff()
    close_card()
    if diff_opened then return end
    diff_opened = true

    -- Check if DiffBandit is installed and available
    local has_diffbandit, diffbandit = pcall(require, "diffbandit")
    if has_diffbandit then
      -- DiffBandit buffers mode: Left = Reference, Right = User Code (editable)
      local session, _ = diffbandit.buffers(ref_buf, user_buf, {
        left_label = "Reference: " .. template.name,
        right_label = string.format("Your Code (%s, %d%%)", score.time_str, score.pct),
      })
      diffbandit_session = session
    else
      -- Fallback to native Neovim side-by-side diff
      if user_win ~= -1 and vim.api.nvim_win_is_valid(user_win) then
        vim.api.nvim_set_current_win(user_win)
      end
      vim.cmd("diffthis")

      vim.cmd("rightbelow vsplit")
      ref_win = vim.api.nvim_get_current_win()
      vim.api.nvim_win_set_buf(ref_win, ref_buf)
      vim.cmd("diffthis")

      local function close_native_diff()
        if ref_win and vim.api.nvim_win_is_valid(ref_win) then
          vim.api.nvim_win_close(ref_win, true)
        end
        if user_win ~= -1 and vim.api.nvim_win_is_valid(user_win) then
          vim.api.nvim_set_current_win(user_win)
          vim.cmd("diffoff!")
        end
      end

      vim.keymap.set("n", "q", close_native_diff, { buffer = ref_buf, silent = true })
      vim.keymap.set("n", "q", close_native_diff, { buffer = user_buf, silent = true })
    end
  end

  -- Keybindings inside Scorecard Modal
  local function bind_card(key, fn)
    vim.keymap.set("n", key, fn, { buffer = card_buf, silent = true, nowait = true })
  end

  bind_card("d", open_diff)
  bind_card("<CR>", open_diff)

  bind_card("q", function()
    close_card()
  end)

  bind_card("<Esc>", function()
    close_card()
  end)

  bind_card("c", function()
    close_card()
    if on_continue then
      on_continue()
    end
  end)

  bind_card("y", function()
    vim.fn.setreg("+", template.solution)
    vim.notify("Copied reference solution to clipboard!", vim.log.levels.INFO)
  end)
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

  local function close_peek()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  vim.keymap.set("n", "q", close_peek, { buffer = buf, silent = true })
  vim.keymap.set("n", "<Esc>", close_peek, { buffer = buf, silent = true })
end

return M
