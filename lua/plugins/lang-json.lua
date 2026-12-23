return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "json" } } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "json-lsp", "prettier" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { jsonls = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { json = { "prettier" }, jsonc = { "prettier" } } } },
}
