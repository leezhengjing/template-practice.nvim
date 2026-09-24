local M = {}

M.defaults = {
  -- Directories to scan for custom template files (e.g. ~/Documents/CS3223/own-library)
  template_dirs = {},

  -- Custom templates defined directly in lua config
  custom_templates = {},

  -- Built-in templates enabled
  include_builtin = true,

  -- UI configuration
  ui = {
    border = "rounded",
    width = 0.8,
    height = 0.75,
  },

  -- Practice session settings
  practice = {
    show_timer_in_winbar = true,
    default_filetype = "cpp",
    ignore_whitespace = true,
    -- If true, provides a starter skeleton comment at top of buffer
    insert_header_prompt = true,
  },

  -- Floating picker keybindings
  picker_keys = {
    select = "<CR>",
    close = { "q", "<Esc>" },
    next = { "j", "<Down>" },
    prev = { "k", "<Up>" },
    preview_scroll_down = "<C-d>",
    preview_scroll_up = "<C-u>",
  },
}

M.options = vim.deepcopy(M.defaults)

--- Setup plugin configuration
---@param opts? table
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
