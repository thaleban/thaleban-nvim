local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(path) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    path,
  })
  if vim.v.shell_error ~= 0 then
    error("Failed to clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(path)

require("lazy").setup({
  -- Must come before the import: lazy.nvim only joins lists from specs loaded after opts_extend
  { "nvim-treesitter/nvim-treesitter", opts_extend = { "ensure_installed" } },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts_extend = { "ensure_installed" } },
  { import = "plugins" },
}, {
  install = { colorscheme = { "terminal" } },
  rocks = { enabled = false },
})
