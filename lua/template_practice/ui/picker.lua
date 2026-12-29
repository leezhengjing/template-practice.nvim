local sources = require("template_practice.sources")
local config = require("template_practice.config")

local M = {}

--- Open interactive template selector window
---@param on_select fun(template: table)
function M.open(on_select)
  local templates = sources.get_all()
  if #templates == 0 then
    vim.notify("TemplatePractice: No templates found! Check template_dirs or builtin templates.", vim.log.levels.WARN)
    return
  end

  local total_w = math.floor(vim.o.columns * (config.options.ui.width or 0.8))
  local total_h = math.floor(vim.o.lines * (config.options.ui.height or 0.75))
  local start_row = math.floor((vim.o.lines - total_h) / 2)
  local start_col = math.floor((vim.o.columns - total_w) / 2)

  local list_w = math.floor(total_w * 0.42)
  local prev_w = total_w - list_w - 2

  -- 1. Create list buffer & window
  local list_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[list_buf].buftype = "nofile"
  vim.bo[list_buf].bufhidden = "wipe"

  local border_style = config.options.ui.border or "rounded"

  local list_win = vim.api.nvim_open_win(list_buf, true, {
    relative = "editor",
    width = list_w,
    height = total_h,
    row = start_row,
    col = start_col,
    style = "minimal",
    border = border_style,
    title = " 📝 Templates to Practice ",
    title_pos = "center",
  })

  -- 2. Create preview buffer & window
  local prev_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[prev_buf].buftype = "nofile"
  vim.bo[prev_buf].bufhidden = "wipe"

  local prev_win = vim.api.nvim_open_win(prev_buf, false, {
    relative = "editor",
    width = prev_w,
    height = total_h,
    row = start_row,
    col = start_col + list_w + 2,
    style = "minimal",
    border = border_style,
    title = " ℹ️ Template Details ",
    title_pos = "center",
  })

  -- Build list lines
  local lines = {}
  for _, tpl in ipairs(templates) do
    local icon = "⚡ "
    if tpl.category == "Data Structures" then
      icon = "📦 "
    elseif tpl.category == "Graph" then
      icon = "🕸️ "
    elseif tpl.category == "Strings" then
      icon = "🔤 "
    elseif tpl.category == "Backtracking" then
      icon = "🔙 "
    elseif tpl.category == "Binary Search" then
      icon = "🔎 "
    elseif tpl.category == "Tree" then
      icon = "🌳 "
    elseif tpl.category == "Greedy" then
      icon = "💰 "
    elseif tpl.category == "Array" then
      icon = "🧮 "
    elseif tpl.category == "Sorting" then
      icon = "📊 "
    end
    table.insert(lines, " " .. icon .. tpl.name)
  end

  vim.api.nvim_buf_set_lines(list_buf, 0, -1, false, lines)
  vim.bo[list_buf].modifiable = false

  -- Cursorline highlighting
  vim.wo[list_win].cursorline = true

  -- Update preview function
  local function update_preview()
    if not vim.api.nvim_win_is_valid(list_win) or not vim.api.nvim_win_is_valid(prev_win) then
      return
    end

    local cursor = vim.api.nvim_win_get_cursor(list_win)
    local idx = cursor[1]
    local tpl = templates[idx]
    if not tpl then return end

    local prev_lines = {
      " 📌 " .. tpl.name,
      string.rep("─", prev_w - 4),
      " Category:   " .. (tpl.category or "General"),
      " Language:   " .. (tpl.filetype or "cpp"),
      "",
      " Description:",
    }

    -- Wrap description
    local desc = tpl.description or "Practice implementing this template from scratch."
    table.insert(prev_lines, "   " .. desc)
    table.insert(prev_lines, "")
    table.insert(prev_lines, string.rep("─", prev_w - 4))
    table.insert(prev_lines, " ⌨️  Controls:")
    table.insert(prev_lines, "   <Enter>   : Start Practice")
    table.insert(prev_lines, "   j / k     : Navigate List")
    table.insert(prev_lines, "   q / <Esc> : Cancel")
    table.insert(prev_lines, "")
    table.insert(prev_lines, string.rep("─", prev_w - 4))
    table.insert(prev_lines, " 💡 Starter / Skeleton Preview:")
    table.insert(prev_lines, "")

    local preview_code = tpl.skeleton or tpl.solution or ""
    for line in preview_code:gmatch("([^\r\n]*)\r?\n?") do
      if #prev_lines > total_h + 30 then break end
      table.insert(prev_lines, " " .. line)
    end

    vim.bo[prev_buf].modifiable = true
    vim.api.nvim_buf_set_lines(prev_buf, 0, -1, false, prev_lines)
    vim.bo[prev_buf].modifiable = false
    vim.bo[prev_buf].filetype = tpl.filetype or "cpp"
  end

  update_preview()

  -- Autocommand for cursor moved in list window
  local group = vim.api.nvim_create_augroup("TemplatePracticePicker_" .. list_buf, { clear = true })
  vim.api.nvim_create_autocmd({ "CursorMoved" }, {
    group = group,
    buffer = list_buf,
    callback = update_preview,
  })

  local function close()
    pcall(vim.api.nvim_del_augroup_by_id, group)
    if vim.api.nvim_win_is_valid(list_win) then vim.api.nvim_win_close(list_win, true) end
    if vim.api.nvim_win_is_valid(prev_win) then vim.api.nvim_win_close(prev_win, true) end
  end

  -- Keybindings
  local keys = config.options.picker_keys
  local function bind(key_or_keys, fn)
    local list = type(key_or_keys) == "table" and key_or_keys or { key_or_keys }
    for _, k in ipairs(list) do
      vim.keymap.set("n", k, fn, { buffer = list_buf, nowait = true, silent = true })
    end
  end

  bind(keys.close, close)

  bind(keys.select, function()
    local cursor = vim.api.nvim_win_get_cursor(list_win)
    local idx = cursor[1]
    local selected = templates[idx]
    close()
    if selected and on_select then
      on_select(selected)
    end
  end)

  -- Scroll preview window from list window
  bind(keys.preview_scroll_down, function()
    if vim.api.nvim_win_is_valid(prev_win) then
      local cur = vim.api.nvim_win_get_cursor(prev_win)
      local total = vim.api.nvim_buf_line_count(prev_buf)
      local next_line = math.min(cur[1] + 10, total)
      vim.api.nvim_win_set_cursor(prev_win, { next_line, 0 })
    end
  end)

  bind(keys.preview_scroll_up, function()
    if vim.api.nvim_win_is_valid(prev_win) then
      local cur = vim.api.nvim_win_get_cursor(prev_win)
      local prev_line = math.max(cur[1] - 10, 1)
      vim.api.nvim_win_set_cursor(prev_win, { prev_line, 0 })
    end
  end)
end

return M
