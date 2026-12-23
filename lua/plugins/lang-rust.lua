return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "rust", "toml" } } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "rust-analyzer" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { rust_analyzer = {} } } },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { rust = { "rustfmt" } },
      formatters = {
        rustfmt = {
          prepend_args = function(_, ctx)
            -- a project's own style file wins
            local project = vim.fs.root(ctx.dirname, { "rustfmt.toml", ".rustfmt.toml" })
            return project and {} or { "--config", "brace_style=AlwaysNextLine" } -- K&R function braces
          end,
        },
      },
    },
  },
}
