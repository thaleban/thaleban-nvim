-- Run by install.sh: fails if anything listed in lua/plugins/lang-*.lua is missing.
-- Quits Neovim only on success, so a crash here reaches the `+cquit` that follows it.
local missing, count = {}, 0
local function need(ok, what)
  count = count + 1
  if not ok then
    table.insert(missing, what)
  end
end

local parsers = require("nvim-treesitter").get_installed("parsers")
local checks = {
  ["nvim-treesitter/nvim-treesitter"] = function(opts)
    for _, parser in ipairs(opts.ensure_installed) do
      need(vim.list_contains(parsers, parser), "treesitter parser: " .. parser)
    end
  end,
  ["WhoIsSethDaniel/mason-tool-installer.nvim"] = function(opts)
    for _, tool in ipairs(opts.ensure_installed) do
      need(require("mason-registry").is_installed(tool), "mason tool: " .. tool)
    end
  end,
  ["neovim/nvim-lspconfig"] = function(opts)
    for server in pairs(opts.servers) do
      need(vim.lsp.is_enabled(server), "LSP server: " .. server)
      local cmd = vim.lsp.config[server].cmd
      need(cmd ~= nil, "LSP config: " .. server)
      if type(cmd) == "table" then
        need(vim.fn.executable(cmd[1]) == 1, "LSP command: " .. cmd[1])
      end
    end
  end,
  ["stevearc/conform.nvim"] = function(opts)
    for _, formatters in pairs(opts.formatters_by_ft) do
      for _, name in ipairs(formatters) do
        need(require("conform").get_formatter_info(name).available, "formatter: " .. name)
      end
    end
  end,
}

for _, file in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lua/plugins/lang-*.lua", false, true)) do
  for _, spec in ipairs(dofile(file)) do
    if checks[spec[1]] then
      checks[spec[1]](spec.opts)
    end
  end
end

if #missing > 0 or count == 0 then
  io.stderr:write("Missing:\n  " .. table.concat(missing, "\n  ") .. "\n")
  vim.cmd.cquit()
end
print(("OK: %d checks passed\n"):format(count))
vim.cmd.qall()
