#!/usr/bin/env bash
# Installs every package this config needs (Arch Linux) and links the Neovim and tmux configs.
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P) # -P: ~/.config/nvim is a link to this folder
config=${XDG_CONFIG_HOME:-$HOME/.config}

packages=(
  neovim tmux
  git curl unzip tar gzip    # download plugins and tools
  base-devel tree-sitter-cli # compile treesitter parsers
  ripgrep fd                 # telescope search
  wl-clipboard xclip         # system clipboard (Wayland, X11)
  ttf-jetbrains-mono-nerd    # icons
  nodejs npm                 # web, JSON, Bash and Python language servers
  python                     # Python tools, clang-format
  go                         # gopls, goimports
  rustup                     # cargo, rustfmt
)

if ! command -v pacman >/dev/null; then
  echo "This script supports Arch Linux only. Install these yourself: ${packages[*]}" >&2
  exit 1
fi
if [[ $EUID -eq 0 ]]; then
  echo "Run as your normal user, not root; sudo is used where needed." >&2
  exit 1
fi

echo "==> System packages"
sudo pacman -S --needed "${packages[@]}"

echo "==> Rust toolchain"
[[ $(rustup toolchain list) == *default* ]] || rustup default stable
rustup component add rustfmt rust-src

link() {
  local source=$1 target=$2 backup
  [[ $(readlink -f "$target") == "$source" ]] && return
  if [[ -e $target || -L $target ]]; then
    backup=$target.bak.$(date +%Y%m%d%H%M%S)
    mv "$target" "$backup"
    echo "Old config moved to $backup"
  fi
  mkdir -p "$(dirname "$target")"
  ln -s "$source" "$target"
}

echo "==> Linking configs into $config"
link "$repo" "$config/nvim"
link "$repo/tmux/tmux.conf" "$config/tmux/tmux.conf"

echo "==> Plugins and treesitter parsers"
nvim --headless "+Lazy! restore" +qa

echo "==> Language servers and formatters"
nvim --headless +MasonToolsInstallSync +qa

echo "==> Checking"
nvim --headless "+luafile $repo/scripts/check.lua" +cquit # check.lua quits by itself when all is well
bindings=$(tmux -L nvim-check -f "$config/tmux/tmux.conf" new-session -d \; list-keys -T root \; kill-server)
if [[ $bindings != *C-h*select-pane* || $bindings != *C-b*display-message* ]]; then
  echo "tmux navigation or the Ctrl+b bar is not working" >&2
  exit 1
fi
if tmux list-sessions &>/dev/null; then
  tmux source-file "$config/tmux/tmux.conf"
  echo "Reloaded the config in your open tmux"
fi
if ! command -v claude >/dev/null; then
  echo "Claude Code is missing, so <leader>ac won't work. Install it from https://code.claude.com/docs"
fi
echo "Done. Set your terminal font to JetBrainsMono Nerd Font, then run: nvim"
