local config = require("template_practice.config")
local status = require("template_practice.ui.status")
local diff_ui = require("template_practice.ui.diff")

local M = {}

--- Active practice session state
local session = {
  template = nil,
  buf = nil,
  win = nil,
  timer = nil,
  elapsed_seconds = 0,
  is_running = false,
}

--- Stop timer
local function stop_timer()
  if session.timer then
    if not session.timer:is_closing() then
      session.timer:stop()
      session.timer:close()
    end
    session.timer = nil
  end
  session.is_running = false
end

--- Start timer loop
local function start_timer()
  stop_timer()
  session.is_running = true

  session.timer = vim.uv.new_timer()
  session.timer:start(
    1000,
    1000,
    vim.schedule_wrap(function()
      if not session.is_running or not session.buf or not vim.api.nvim_buf_is_valid(session.buf) then
        stop_timer()
        return
      end
      session.elapsed_seconds = session.elapsed_seconds + 1
      if config.options.practice.show_timer_in_winbar then
        status.update_winbar(session.buf, session.template, session.elapsed_seconds, true)
      end
    end)
  )
end

--- Get initial lines for practice buffer
---@param template table
---@return string[]
local function get_initial_lines(template)
  local lines = {}
  if config.options.practice.insert_header_prompt then
    table.insert(lines, "// ============================================================")
    table.insert(lines, "// 🏋️  Template Practice: " .. template.name)
    if template.description and template.description ~= "" then
      table.insert(lines, "// 📌  Goal: " .. template.description)
    end
    table.insert(lines, "// 💡  Commands:")
    table.insert(lines, "//     :Template submit  -> Check against reference template & diff")
    table.insert(lines, "//     :Template peek    -> Peek at the reference solution")
    table.insert(lines, "//     :Template reset   -> Reset code to skeleton")
    table.insert(lines, "// ============================================================")
    table.insert(lines, "")
  end

  if template.skeleton and template.skeleton:gsub("%s", "") ~= "" then
    for line in template.skeleton:gmatch("([^\r\n]*)\r?\n?") do
      table.insert(lines, line)
    end
  else
    table.insert(lines, "")
  end

  return lines
end

--- Start a practice session for given template
---@param template table
function M.start(template)
  if session.buf and vim.api.nvim_buf_is_valid(session.buf) then
    stop_timer()
  end

  session.template = template
  session.elapsed_seconds = 0

  -- Create practice buffer
  local buf = vim.api.nvim_create_buf(true, false)
  session.buf = buf

  -- Set buffer name and filetype
  local ft = template.filetype or config.options.practice.default_filetype or "cpp"
  local ext = "cpp"
  if ft == "python" then ext = "py"
  elseif ft == "rust" then ext = "rs"
  elseif ft == "go" then ext = "go"
  elseif ft == "java" then ext = "java"
  end

  local sanitized_name = template.name:gsub("[^%w_%-]", "_")
  local bufname = string.format("practice_%s.%s", sanitized_name, ext)
  pcall(vim.api.nvim_buf_set_name, buf, bufname)

  vim.bo[buf].filetype = ft
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].swapfile = false
  vim.bo[buf].bufhidden = "wipe"

  -- Populate buffer
  local initial_lines = get_initial_lines(template)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, initial_lines)

  -- Switch to buffer in current window
  vim.api.nvim_set_current_buf(buf)
  session.win = vim.api.nvim_get_current_win()

  -- Position cursor at the end
  local total_lines = vim.api.nvim_buf_line_count(buf)
  vim.api.nvim_win_set_cursor(session.win, { total_lines, 0 })

  -- Start timer
  start_timer()
  if config.options.practice.show_timer_in_winbar then
    status.update_winbar(buf, template, 0, true)
  end

  -- Autocommand to clean up timer on buffer wipeout
  local group = vim.api.nvim_create_augroup("TemplatePracticeSession_" .. buf, { clear = true })
  vim.api.nvim_create_autocmd({ "BufWipeout" }, {
    group = group,
    buffer = buf,
    callback = function()
      stop_timer()
      session.buf = nil
      session.template = nil
    end,
  })

  vim.notify(
    string.format("Started practicing '%s'! Timer is running. Type :Template submit when done.", template.name),
    vim.log.levels.INFO
  )
end

--- Submit practice session
function M.submit()
  if not session.buf or not vim.api.nvim_buf_is_valid(session.buf) or not session.template then
    vim.notify("No active template practice session to submit!", vim.log.levels.WARN)
    return
  end

  stop_timer()

  if config.options.practice.show_timer_in_winbar then
    status.update_winbar(session.buf, session.template, session.elapsed_seconds, false)
  end

  diff_ui.show_comparison(session.buf, session.template, session.elapsed_seconds, function()
    -- On continue:
    start_timer()
  end)
end

--- Peek at reference solution
function M.peek()
  if not session.template then
    vim.notify("No active template practice session!", vim.log.levels.WARN)
    return
  end
  diff_ui.peek_solution(session.template)
end

--- Reset current practice buffer
function M.reset()
  if not session.buf or not vim.api.nvim_buf_is_valid(session.buf) or not session.template then
    vim.notify("No active template practice session to reset!", vim.log.levels.WARN)
    return
  end

  local initial_lines = get_initial_lines(session.template)
  vim.api.nvim_buf_set_lines(session.buf, 0, -1, false, initial_lines)
  session.elapsed_seconds = 0
  start_timer()
  vim.notify("Reset practice buffer to skeleton.", vim.log.levels.INFO)
end

--- Cancel / Abort practice session
function M.cancel()
  if session.buf and vim.api.nvim_buf_is_valid(session.buf) then
    stop_timer()
    vim.api.nvim_buf_delete(session.buf, { force = true })
    session.buf = nil
    session.template = nil
    vim.notify("Template practice session canceled.", vim.log.levels.INFO)
  else
    vim.notify("No active template practice session.", vim.log.levels.WARN)
  end
end

--- Get current session status
function M.get_status()
  return {
    template = session.template,
    elapsed_seconds = session.elapsed_seconds,
    is_running = session.is_running,
  }
end

return M
