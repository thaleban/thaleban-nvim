-- Formatters are set per language in lang-*.lua
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ lsp_format = "fallback" })
      end,
      mode = { "n", "x" },
      desc = "Format",
    },
  },
  opts = { format_on_save = { timeout_ms = 2000, lsp_format = "fallback" } },
}
