return {
  "coder/claudecode.nvim",
  cmd = { "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeStart", "ClaudeCodeStatus" },
  keys = {
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    {
      "<leader>ar",
      function()
        local buf = require("claudecode.terminal").get_active_terminal_bufnr()
        if not buf then
          vim.cmd("ClaudeCode --resume")
          return
        end
        -- Already running: a second start would only hide it. Enter is left to you, in case a draft is in the prompt
        vim.cmd("ClaudeCodeOpen")
        vim.api.nvim_chan_send(vim.bo[buf].channel, "/resume")
      end,
      desc = "Resume a Claude session",
    },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add this file to Claude" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "x", desc = "Send selection to Claude" },
    { "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", ft = "NvimTree", desc = "Add file to Claude" },
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude's change" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Reject Claude's change" },
  },
  opts = {
    terminal = { provider = "native" },
    -- One window with the diff; the temporary tab keeps the original file from showing beside it
    diff_opts = { layout = "unified", open_in_new_tab = true },
  },
}
