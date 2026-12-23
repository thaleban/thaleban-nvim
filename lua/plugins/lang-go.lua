return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "go", "gomod", "gosum" } } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "gopls", "goimports" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { gopls = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { go = { "goimports" } } } },
}
