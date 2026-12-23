return {
  "nvim-tree/nvim-tree.lua",
  lazy = false, -- so `nvim <dir>` opens the tree
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = { { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File explorer" } },
  opts = {},
}
