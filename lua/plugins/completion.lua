return {
  "saghen/blink.cmp",
  version = "1.*", -- release tags ship a prebuilt binary
  opts = {
    keymap = {
      preset = "enter",
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-y>"] = { "select_and_accept", "fallback" },
      ["<C-n>"] = { "cancel", "fallback" },
    },
    completion = { documentation = { auto_show = true } },
  },
}
