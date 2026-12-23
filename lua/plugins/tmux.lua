-- Maps Ctrl+h/j/k/l to move between Neovim windows and tmux panes; tmux/tmux.conf has the tmux side
return {
  "christoomey/vim-tmux-navigator",
  lazy = false,
  config = function()
    -- The plugin's terminal maps use Vim-only syntax, which Neovim types into the terminal as text
    vim.keymap.set("t", "<C-h>", "<cmd>TmuxNavigateLeft<cr>")
    vim.keymap.set("t", "<C-l>", "<cmd>TmuxNavigateRight<cr>")
    -- Ctrl+j and Ctrl+k go to the program in the terminal (new line, delete line in Claude)
    pcall(vim.keymap.del, "t", "<C-j>")
    pcall(vim.keymap.del, "t", "<C-k>")
  end,
}
