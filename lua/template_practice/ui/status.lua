local utils = require("template_practice.utils")

local M = {}

--- Generate status string for winbar or statusline
---@param template? table
---@param seconds integer
---@param is_running boolean
---@return string
function M.render_status(template, seconds, is_running)
  if not template then
    return ""
  end

  local time_str = utils.format_time(seconds)
  local status_icon = is_running and "⏱️ " or "⏸️ "
  return string.format(
    " %s%%#Special#%s%%* │ %%#Title#%s%%* │ %%#Comment#[:Template submit to finish]%%*",
    status_icon,
    time_str,
    template.name
  )
end

--- Update winbar on windows showing practice buffer
---@param buf integer
---@param template table
---@param seconds integer
---@param is_running boolean
function M.update_winbar(buf, template, seconds, is_running)
  local status_text = M.render_status(template, seconds, is_running)
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    if vim.api.nvim_win_is_valid(win) then
      pcall(function()
        vim.wo[win].winbar = status_text
      end)
    end
  end
end

return M
