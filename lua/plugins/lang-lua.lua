return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "lua", "luadoc", "vim", "vimdoc" } },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = { "lua-language-server", "stylua" } },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          settings = {
            Lua = {
              runtime = { version = "LuaJIT" },
              workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { lua = { "stylua" } },
      formatters = {
        stylua = {
          prepend_args = function(_, ctx)
            -- flags would override a project's own style file
            local project = vim.fs.root(ctx.dirname, { "stylua.toml", ".stylua.toml", ".editorconfig" })
            return project and {} or { "--indent-type", "Spaces", "--indent-width", "2" }
          end,
        },
      },
    },
  },
}
