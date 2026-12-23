return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "bash" } } },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = { "bash-language-server", "shellcheck", "shfmt" } },
  },
  { "neovim/nvim-lspconfig", opts = { servers = { bashls = {} } } },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { sh = { "shfmt" }, bash = { "shfmt" } },
      formatters = {
        shfmt = {
          prepend_args = function(_, ctx)
            -- shfmt ignores .editorconfig when given style flags
            local project = vim.fs.root(ctx.dirname, ".editorconfig")
            return project and {} or { "-fn" } -- K&R: function brace on its own line
          end,
        },
      },
    },
  },
}
