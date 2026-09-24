local config = require("template_practice.config")
local picker = require("template_practice.ui.picker")
local practice = require("template_practice.practice")
local sources = require("template_practice.sources")
local status = require("template_practice.ui.status")

local M = {}

--- Initialize plugin with user configuration
---@param opts? table
function M.setup(opts)
  config.setup(opts)
end

--- Open interactive template picker
function M.list()
  picker.open(function(selected)
    practice.start(selected)
  end)
end

--- Start practice on a specific template by ID or name
---@param id string
function M.start(id)
  local tpl = sources.get_by_id(id)
  if not tpl then
    vim.notify("Template not found: " .. id, vim.log.levels.ERROR)
    return
  end
  practice.start(tpl)
end

--- Submit current practice session and inspect diff
function M.submit()
  practice.submit()
end

--- Peek at reference solution without submitting
function M.peek()
  practice.peek()
end

--- Reset practice buffer back to skeleton
function M.reset()
  practice.reset()
end

--- Cancel active practice session
function M.cancel()
  practice.cancel()
end

--- Get current timer / template status (ideal for lualine or statusline)
---@return string
function M.statusline()
  local s = practice.get_status()
  return status.render_status(s.template, s.elapsed_seconds, s.is_running)
end

return M
