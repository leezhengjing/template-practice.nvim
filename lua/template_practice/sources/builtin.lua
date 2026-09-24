local M = {}

--- Get plugin root directory
---@return string
local function get_plugin_root()
  local str = debug.getinfo(1, "S").source:sub(2)
  -- source is .../lua/template_practice/sources/builtin.lua
  -- go up 4 levels to get plugin root
  return vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(str))))
end

--- Load all built-in templates from the templates directory
---@return table[]
function M.load()
  local templates = {}
  local plugin_root = get_plugin_root()
  local templates_dir = vim.fs.joinpath(plugin_root, "templates")

  if vim.fn.isdirectory(templates_dir) == 1 then
    -- Find all .lua files under templates_dir
    local handle = vim.uv.fs_scandir(templates_dir)
    if handle then
      local function scan_dir(dir_path)
        local h = vim.uv.fs_scandir(dir_path)
        if not h then return end
        while true do
          local name, typ = vim.uv.fs_scandir_next(h)
          if not name then break end
          local full_path = vim.fs.joinpath(dir_path, name)
          if typ == "directory" then
            scan_dir(full_path)
          elseif typ == "file" and name:match("%.lua$") then
            local ok, tpl = pcall(dofile, full_path)
            if ok and type(tpl) == "table" and tpl.id and tpl.solution then
              table.insert(templates, tpl)
            end
          end
        end
      end
      scan_dir(templates_dir)
    end
  end

  return templates
end

return M
