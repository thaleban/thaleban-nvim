return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "python" } } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "basedpyright", "ruff" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { basedpyright = {}, ruff = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { python = { "ruff_organize_imports", "ruff_format" } } } },
}
