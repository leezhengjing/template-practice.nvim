local config = require("template_practice.config")
local builtin = require("template_practice.sources.builtin")

local M = {}

--- Format template from raw code file (e.g. from custom directory)
---@param file_path string
---@return table?
local function template_from_file(file_path)
  local file = io.open(file_path, "r")
  if not file then return nil end
  local content = file:read("*a")
  file:close()

  local filename = vim.fs.basename(file_path)
  local ext = vim.fn.fnamemodify(filename, ":e")
  local name = vim.fn.fnamemodify(filename, ":r"):gsub("_", " "):gsub("-", " ")
  -- Capitalize words
  name = name:gsub("(%a)([%w_']*)", function(first, rest)
    return first:upper() .. rest:lower()
  end)

  local ft = "cpp"
  if ext == "py" then ft = "python"
  elseif ext == "rs" then ft = "rust"
  elseif ext == "go" then ft = "go"
  elseif ext == "java" then ft = "java"
  end

  return {
    id = "custom_" .. filename:gsub("%W", "_"),
    name = name .. " (Local)",
    category = "Custom / Local",
    filetype = ft,
    description = "Custom template from " .. file_path,
    solution = content,
    skeleton = nil,
    path = file_path,
  }
end

--- Load templates from a custom directory
---@param dir_path string
---@return table[]
local function load_from_dir(dir_path)
  local templates = {}
  local expanded = vim.fn.expand(dir_path)
  if vim.fn.isdirectory(expanded) ~= 1 then
    return templates
  end

  local handle = vim.uv.fs_scandir(expanded)
  if not handle then return templates end

  while true do
    local name, typ = vim.uv.fs_scandir_next(handle)
    if not name then break end
    if typ == "file" and (name:match("%.cpp$") or name:match("%.h$") or name:match("%.py$")) then
      local full_path = vim.fs.joinpath(expanded, name)
      local tpl = template_from_file(full_path)
      if tpl then
        table.insert(templates, tpl)
      end
    end
  end

  return templates
end

--- Get all loaded templates from all active sources
---@return table[]
function M.get_all()
  local all = {}
  local seen = {}

  -- 1. Built-in templates
  if config.options.include_builtin ~= false then
    local builtins = builtin.load()
    for _, t in ipairs(builtins) do
      if not seen[t.id] then
        seen[t.id] = true
        table.insert(all, t)
      end
    end
  end

  -- 2. Custom directories
  if config.options.template_dirs and type(config.options.template_dirs) == "table" then
    for _, dir in ipairs(config.options.template_dirs) do
      local dir_templates = load_from_dir(dir)
      for _, t in ipairs(dir_templates) do
        if not seen[t.id] then
          seen[t.id] = true
          table.insert(all, t)
        end
      end
    end
  end

  -- 3. Custom templates directly configured
  if config.options.custom_templates and type(config.options.custom_templates) == "table" then
    for _, t in ipairs(config.options.custom_templates) do
      if t.id and t.solution and not seen[t.id] then
        seen[t.id] = true
        table.insert(all, t)
      end
    end
  end

  -- Sort by category then name
  table.sort(all, function(a, b)
    if (a.category or "") == (b.category or "") then
      return (a.name or a.id) < (b.name or b.id)
    end
    return (a.category or "") < (b.category or "")
  end)

  return all
end

--- Get template by ID
---@param id string
---@return table?
function M.get_by_id(id)
  local all = M.get_all()
  for _, t in ipairs(all) do
    if t.id == id or t.name == id then
      return t
    end
  end
  return nil
end

--- Future extensibility hook: register custom source provider
--- e.g., remote API, Git repository, competitive programming platforms
---@param provider table
function M.register_source(provider)
  -- provider: { name = "...", fetch = function(cb) ... end }
  -- easily extensible for remote syncing
end

return M
