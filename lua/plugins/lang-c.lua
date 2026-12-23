-- K&R: function braces on their own line, other braces on the same line
local style = vim.json.encode({
  BasedOnStyle = "LLVM",
  BreakBeforeBraces = "Linux",
  IndentWidth = 8,
  ContinuationIndentWidth = 8,
  AccessModifierOffset = -8,
  UseTab = "Never",
  AllowShortFunctionsOnASingleLine = "None",
})

return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "c", "cpp" } } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "clangd", "clang-format" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { clangd = {} } } },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { c = { "clang-format" }, cpp = { "clang-format" } },
      formatters = {
        ["clang-format"] = {
          prepend_args = function(_, ctx)
            -- a project's own style file wins
            local project = vim.fs.root(ctx.dirname, { ".clang-format", "_clang-format" })
            return project and {} or { "--style=" .. style }
          end,
        },
      },
    },
  },
}
