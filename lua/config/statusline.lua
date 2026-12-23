local modes = {
  n = { "NORMAL", "Normal" },
  i = { "INSERT", "Insert" },
  v = { "VISUAL", "Visual" },
  V = { "V-LINE", "Visual" },
  ["\22"] = { "V-BLOCK", "Visual" },
  s = { "SELECT", "Visual" },
  S = { "S-LINE", "Visual" },
  ["\19"] = { "S-BLOCK", "Visual" },
  R = { "REPLACE", "Replace" },
  c = { "COMMAND", "Command" },
  t = { "TERMINAL", "Insert" },
}

function _G.statusline()
  local mode = modes[vim.fn.mode()] or modes.n
  local file = vim.bo.buftype == "" and "%f" or "%t" -- terminal paths are long, show only the program
  return table.concat({
    "%#StatusMode" .. mode[2] .. "# " .. mode[1] .. " %* ",
    "%<" .. file .. " %m%r%=",
    vim.diagnostic.status(),
    "   %{&filetype}   %l:%c   %P ",
  })
end

vim.o.statusline = "%!v:lua.statusline()"
vim.o.laststatus = 3 -- one bar for the whole screen
vim.o.showmode = false

vim.api.nvim_create_autocmd("DiagnosticChanged", { command = "redrawstatus" })
