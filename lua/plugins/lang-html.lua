return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "html" } } },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = { "html-lsp", "emmet-language-server", "htmlhint", "prettier" } },
  },
  { "neovim/nvim-lspconfig", opts = { servers = { html = {}, emmet_language_server = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { html = { "prettier" } } } },
  {
    "mfussenegger/nvim-lint",
    ft = "html",
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = { html = { "htmlhint" } }
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        callback = function()
          lint.try_lint()
        end,
      })
      lint.try_lint() -- the file that loaded this plugin is already open
    end,
  },
  {
    "brianhuster/live-preview.nvim",
    cmd = "LivePreview",
    keys = {
      { "<leader>ps", "<cmd>LivePreview start<cr>", desc = "Preview in the browser" },
      { "<leader>pc", "<cmd>LivePreview close<cr>", desc = "Stop the preview" },
    },
  },
  { "windwp/nvim-ts-autotag", event = { "BufReadPre", "BufNewFile" }, opts = {} },
}
