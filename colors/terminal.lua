-- Uses only the terminal's own 16 colors, so Neovim follows the terminal theme.
-- Only the Claude diff backgrounds are fixed shades: the 16 colors are too bright behind code.
-- 1 red, 2 green, 3 yellow, 4 blue, 5 magenta, 6 cyan, 8 grey
vim.cmd("highlight clear")
vim.g.colors_name = "terminal"

local dark = vim.o.background == "dark"
local bright = dark and 8 or 0 -- the bright set is hard to read on a light background
local keyword = dark and 3 or 5 -- magenta is too dark in some dark themes
local groups = {
  Comment = { ctermfg = 8, cterm = { italic = true } },
  Statement = { ctermfg = keyword },
  PreProc = { ctermfg = keyword },
  Type = { ctermfg = bright + 3 },
  ["@type.builtin"] = { link = "Type" },
  Constant = { ctermfg = bright + 1 },
  String = { ctermfg = bright + 2 },
  Function = { ctermfg = bright + 4 },
  Special = { ctermfg = bright + 6 },
  Identifier = {},
  LineNr = { ctermfg = 8 },
  CursorLineNr = { ctermfg = bright + 3, cterm = { bold = true } },
  WinSeparator = { ctermfg = 8 },
  StatusLine = {},
  StatusLineNC = { ctermfg = 8 },
  StatusModeNormal = { ctermfg = bright + 4, cterm = { reverse = true, bold = true } },
  StatusModeInsert = { ctermfg = bright + 2, cterm = { reverse = true, bold = true } },
  StatusModeVisual = { ctermfg = keyword, cterm = { reverse = true, bold = true } },
  StatusModeReplace = { ctermfg = bright + 1, cterm = { reverse = true, bold = true } },
  StatusModeCommand = { ctermfg = bright + 3, cterm = { reverse = true, bold = true } },
  ClaudeCodeInlineDiffAdd = { ctermbg = dark and 22 or 194 },
  ClaudeCodeInlineDiffDelete = { ctermbg = dark and 52 or 224 },
  ClaudeCodeInlineDiffAddSign = { ctermfg = bright + 2 },
  ClaudeCodeInlineDiffDeleteSign = { ctermfg = bright + 1 },
}
for name, hl in pairs(groups) do
  vim.api.nvim_set_hl(0, name, hl)
end
