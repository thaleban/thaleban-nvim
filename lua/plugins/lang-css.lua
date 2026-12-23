return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "css", "scss" } } },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = { "css-lsp", "tailwindcss-language-server", "prettier" } },
  },
  { "neovim/nvim-lspconfig", opts = { servers = { cssls = {}, tailwindcss = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { css = { "prettier" }, scss = { "prettier" } } } },
}
