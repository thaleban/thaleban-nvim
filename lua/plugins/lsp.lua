-- Servers and tools are set per language in lang-*.lua
return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function(_, opts)
      for name, config in pairs(opts.servers) do
        vim.lsp.config(name, config)
        vim.lsp.enable(name)
      end
    end,
  },
  { "mason-org/mason.nvim", opts = {} },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    lazy = false,
    dependencies = { "mason-org/mason.nvim" },
    -- headless runs install through :MasonToolsInstallSync instead
    opts = { run_on_start = #vim.api.nvim_list_uis() > 0 },
  },
}
