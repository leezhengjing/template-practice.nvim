if vim.g.loaded_template_practice then
  return
end
vim.g.loaded_template_practice = true

local subcommands = {
  list = function()
    require("template_practice").list()
  end,
  submit = function()
    require("template_practice").submit()
  end,
  peek = function()
    require("template_practice").peek()
  end,
  show = function()
    require("template_practice").peek()
  end,
  reset = function()
    require("template_practice").reset()
  end,
  cancel = function()
    require("template_practice").cancel()
  end,
  abort = function()
    require("template_practice").cancel()
  end,
}

local function complete_subcommands(arg_lead, cmd_line, _)
  local parts = vim.split(cmd_line, "%s+", { trimempty = true })
  if #parts == 1 or (#parts == 2 and not cmd_line:match("%s$")) then
    local candidates = { "list", "submit", "peek", "reset", "cancel", "start" }
    local matches = {}
    for _, c in ipairs(candidates) do
      if vim.startswith(c, arg_lead) then
        table.insert(matches, c)
      end
    end
    return matches
  elseif parts[2] == "start" then
    local sources = require("template_practice.sources")
    local matches = {}
    for _, tpl in ipairs(sources.get_all()) do
      if vim.startswith(tpl.id, arg_lead) then
        table.insert(matches, tpl.id)
      end
    end
    return matches
  end
  return {}
end

local function handle_command(opts)
  local args = vim.split(opts.args, "%s+", { trimempty = true })
  local subcmd = args[1] or "list"

  if subcmd == "start" and args[2] then
    require("template_practice").start(args[2])
    return
  end

  local fn = subcommands[subcmd]
  if fn then
    fn()
  else
    vim.notify(
      string.format("Unknown Template subcommand: '%s'. Valid: list, submit, peek, reset, cancel, start", subcmd),
      vim.log.levels.ERROR
    )
  end
end

-- Register both :Template and :TemplatePractice commands
vim.api.nvim_create_user_command("Template", handle_command, {
  nargs = "*",
  complete = complete_subcommands,
  desc = "Template Practice: list, submit, peek, reset, cancel",
})

vim.api.nvim_create_user_command("TemplatePractice", handle_command, {
  nargs = "*",
  complete = complete_subcommands,
  desc = "Template Practice: list, submit, peek, reset, cancel",
})
