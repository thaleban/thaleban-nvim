-- Parsers are set per language in lang-*.lua
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function(_, opts)
    local task = require("nvim-treesitter").install(opts.ensure_installed)
    if #vim.api.nvim_list_uis() == 0 then
      task:wait(300000) -- install.sh runs headless and must not quit mid-build
    end
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        pcall(vim.treesitter.start, ev.buf) -- filetypes without a parser keep regex syntax
      end,
    })
  end,
}
