#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd -P)
only=all
deps=yes
for arg in "$@"; do
  case "$arg" in
    nvim|review|all) only=$arg ;;
    --no-brew) deps=no ;;
    *) echo "Usage: ./install.sh [all|nvim|review] [--no-brew]" >&2; exit 2 ;;
  esac
done

if [[ $deps == yes ]]; then
  command -v brew >/dev/null || { echo "Installer Homebrew ou utiliser --no-brew." >&2; exit 1; }
  DOTFILES_ONLY=$only HOMEBREW_NO_AUTO_UPDATE=1 brew bundle install --no-upgrade --file="$root/Brewfile"
fi

backup=""
save_original() {
  local path=$1
  if [[ -z $backup ]]; then
    mkdir -p "$HOME/.dotfiles-backups"
    backup=$(mktemp -d "$HOME/.dotfiles-backups/$(date +%Y%m%d-%H%M%S)-XXXXXX")
    echo "Sauvegarde dans $backup"
  fi
  local dest="$backup/${path#"$HOME/"}"
  mkdir -p "$(dirname "$dest")"
  if [[ $2 == move ]]; then
    mv "$path" "$dest"
  else
    cp -p "$path" "$dest"
  fi
}

link_config() {
  local source="$root/$1" target=$2
  [[ -e "$source" ]] || { echo "Fichier absent $source" >&2; exit 1; }
  if [[ -L $target && $(readlink "$target") == "$source" ]]; then return; fi
  mkdir -p "$(dirname "$target")"
  if [[ -e $target || -L $target ]]; then save_original "$target" move; fi
  ln -s "$source" "$target"
  echo "$target -> $source"
}

if [[ $only != review ]]; then
  link_config nvim "$HOME/.config/nvim"
fi

if [[ $only != nvim ]]; then
  link_config tuicr/config.toml "$HOME/.config/tuicr/config.toml"
  link_config git/review.gitconfig "$HOME/.config/git/review.gitconfig"
  link_config starship/starship.toml "$HOME/.config/starship.toml"
  link_config starship/starship-light.toml "$HOME/.config/starship-light.toml"
  link_config zsh/review.zsh "$HOME/.config/review.zsh"
  if command -v lazygit >/dev/null; then
    link_config lazygit/config.yml "$(lazygit --print-config-dir)/config.yml"
  fi

  hook='[[ -r "$HOME/.config/review.zsh" ]] && source "$HOME/.config/review.zsh"'
  if ! grep -Fxq "$hook" "$HOME/.zshrc" 2>/dev/null; then
    if [[ -f $HOME/.zshrc ]]; then save_original "$HOME/.zshrc" copy; fi
    printf '\n# Revue de code\n%s\n' "$hook" >> "$HOME/.zshrc"
  fi
  include='~/.config/git/review.gitconfig'
  if ! git config --global --get-all include.path | grep -Fxq "$include"; then
    if [[ -f $HOME/.gitconfig ]]; then save_original "$HOME/.gitconfig" copy; fi
    git config --global --add include.path "$include"
  fi
fi
echo "Installation terminée."
