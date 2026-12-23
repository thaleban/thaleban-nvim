# thaleban-nvim

Neovim and tmux config using lazy.nvim, with one file per language. Requires Arch Linux and Neovim 0.12+.

```bash
./install.sh
```

The script installs everything below, moves any existing
`~/.config/nvim` and `~/.config/tmux/tmux.conf` to `*.bak.<date>`, links this repo's versions in
their place, and checks the result.

## Structure

```
init.lua
colors/terminal.lua      colors taken from the terminal theme
lua/config/              options, keymaps, statusline, lazy.nvim setup
lua/plugins/*.lua        one file per plugin area
lua/plugins/lang-*.lua   one file per language
tmux/tmux.conf           tmux settings
```

To add a language, copy a `lang-*.lua` file, change the names, and run `./install.sh` again.
To remove one, delete its file.

## Plugins

| Plugin | Purpose |
| --- | --- |
| lazy.nvim | plugin manager |
| nvim-lspconfig | language server settings |
| mason.nvim, mason-tool-installer.nvim | install language tools |
| blink.cmp | completion |
| conform.nvim | format on save |
| nvim-treesitter | syntax highlighting |
| telescope.nvim, plenary.nvim | search (plenary is its library) |
| nvim-tree.lua, nvim-web-devicons | file explorer and icons |
| nvim-autopairs | close brackets and quotes |
| claudecode.nvim | Claude Code inside Neovim |
| vim-tmux-navigator | move between Neovim windows and tmux panes |
| nvim-lint | show HTML mistakes found by htmlhint |
| live-preview.nvim | live HTML preview in the browser |
| cord.nvim | show the current file and folder name on Discord |
| nvim-ts-autotag | close and rename HTML/JSX tags |

## System packages (pacman)

| Package | Needed for |
| --- | --- |
| neovim | editor |
| tmux | terminal panes |
| git, curl, unzip, tar, gzip | downloading plugins and tools |
| base-devel, tree-sitter-cli | compiling treesitter parsers |
| ripgrep, fd | Telescope search |
| wl-clipboard, xclip | system clipboard (Wayland, X11) |
| ttf-jetbrains-mono-nerd | icons |
| nodejs, npm | web, JSON, Bash and Python language servers |
| python | Python tools, clang-format |
| go | gopls, goimports |
| rustup | cargo, rustfmt, rust-src |

Claude Code (`claude`) is not in the pacman repos. Install it yourself from
https://code.claude.com/docs; `install.sh` only warns if it is missing.

## Language tools (Mason)

| Language | Language servers | Formatter / linter |
| --- | --- | --- |
| Python | basedpyright, ruff | ruff |
| Go | gopls | goimports |
| Rust | rust-analyzer | rustfmt (from rustup) |
| C / C++ | clangd | clang-format |
| Bash | bash-language-server | shfmt, shellcheck |
| Lua | lua-language-server | stylua |
| JS / TS / React | typescript-language-server, eslint-lsp | prettier |
| HTML | html-lsp, emmet-language-server | prettier, htmlhint |
| CSS / SCSS | css-lsp, tailwindcss-language-server | prettier |
| JSON | json-lsp | prettier |

## Code style

C and C++ indent with 8 spaces, Python with 4, Go with tabs, Rust with 4, the rest with 2.

C, C++, Rust and Bash use K&R braces: function braces on their own line, `if` and loops on the same
line. JS, TS, CSS and Go keep every brace on the same line, because their formatters have no option
for it. A project's own `.clang-format`, `rustfmt.toml` or `.editorconfig` wins. Plain
`cargo fmt` moves Rust braces back; use `cargo fmt -- --config brace_style=AlwaysNextLine`.

## Keys (leader is Space)

| Key | Action |
| --- | --- |
| `<leader>e` | file explorer |
| `<leader>ff` / `fg` / `fb` / `fh` | find files / text / buffers / help |
| `<C-j>` / `<C-k>` | next / previous suggestion (while typing) |
| `<C-y>` or `Enter` / `<C-n>` | accept / close suggestions |
| `<leader>cf` | format (also runs on save) |
| `<leader>ac` / `af` / `ar` | Claude Code: open or close / focus / resume a session |
| `<leader>ab` / `as` | send Claude this file / the selection |
| `<leader>aa` / `ad` | accept / reject Claude's change |
| `<leader>ps` / `pc` | start / stop the browser preview (open Neovim in the project folder) |
| `<leader>d` | show diagnostic |
| `gd` / `grr` / `grn` / `gra` / `K` | definition / references / rename / code action / docs |
| `<C-h/j/k/l>` | move between Neovim windows and tmux panes |
| tmux prefix, `<C-l>` | clear the terminal screen |
| `<C-b>` (tmux prefix) | show the tmux bar until the next key; new output is not drawn until then |
| tmux prefix, `w` | list tmux windows |
| tmux prefix, `b` | show or hide the tmux bar |
| tmux prefix, `r` | reload the tmux config |
