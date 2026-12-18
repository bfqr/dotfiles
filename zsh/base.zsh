# Homebrew sur Apple Silicon ou Intel, sans chemin personnel.
if ! command -v brew >/dev/null 2>&1; then
  for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x $brew_bin ]]; then
      eval "$("$brew_bin" shellenv)"
      break
    fi
  done
fi

# Évite de doubler les hooks si le fichier est chargé plusieurs fois.
[[ -n ${_DOTFILES_BASE_LOADED:-} ]] && return
typeset -g _DOTFILES_BASE_LOADED=1

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh --cmd cd)"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
if command -v fzf >/dev/null 2>&1; then
  if _dotfiles_fzf_init=$(fzf --zsh 2>/dev/null); then
    eval "$_dotfiles_fzf_init"
  elif command -v brew >/dev/null 2>&1; then
    # Compatibilité avec les versions fzf antérieures à --zsh.
    _dotfiles_fzf_shell="$(brew --prefix fzf)/shell"
    [[ -r $_dotfiles_fzf_shell/completion.zsh ]] && source "$_dotfiles_fzf_shell/completion.zsh"
    [[ -r $_dotfiles_fzf_shell/key-bindings.zsh ]] && source "$_dotfiles_fzf_shell/key-bindings.zsh"
  fi
  unset _dotfiles_fzf_init _dotfiles_fzf_shell
fi

alias t='tig --all'
