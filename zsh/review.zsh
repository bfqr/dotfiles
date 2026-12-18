alias review='tuicr -w'

if [[ $OSTYPE == darwin* && -r "$HOME/.config/starship-light.toml" ]]; then
  autoload -Uz add-zsh-hook
  sync_starship_appearance() {
    local config="$HOME/.config/starship-light.toml"
    local fg='#1f2328' bg='#ffffff' muted='#656d76'
    local blue='#0550ae' purple='#6639ba' red='#cf222e' string='#0a3069'
    if [[ $(defaults read -g AppleInterfaceStyle 2>/dev/null) == Dark ]]; then
      config="$HOME/.config/starship.toml"
      fg='#e6edf3' bg='#0d1117' muted='#8b949e'
      blue='#79c0ff' purple='#d2a8ff' red='#ff7b72' string='#a5d6ff'
    fi
    export STARSHIP_CONFIG="$config"
    [[ $config == ${_review_theme_applied:-} ]] && return 0
    typeset -g _review_theme_applied="$config"

    if (( $+parameters[ZSH_HIGHLIGHT_STYLES] )); then
      local token
      for token in arg0 alias suffix-alias global-alias builtin function command hashed-command precommand autodirectory; do
        ZSH_HIGHLIGHT_STYLES[$token]="fg=$blue"
      done
      for token in single-quoted-argument double-quoted-argument dollar-quoted-argument; do
        ZSH_HIGHLIGHT_STYLES[$token]="fg=$string"
      done
      ZSH_HIGHLIGHT_STYLES[path]="fg=$fg"
      ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=$purple"
      ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=$purple"
      ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=$red"
      ZSH_HIGHLIGHT_STYLES[comment]="fg=$muted"
    fi
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=$muted"
    export LSCOLORS="exfxcxdxbxegedabagacad"

    # Couleurs de la session uniquement, sans modifier les profils du terminal.
    if [[ -t 1 && -z $TMUX && $TERM_PROGRAM == (ghostty|iTerm.app|vscode) ]]; then
      printf '\e]10;%s\a\e]11;%s\a\e]12;%s\a' "$fg" "$bg" "$blue"
      printf '\e]4;4;%s\a\e]4;5;%s\a' "$blue" "$purple"
    fi
  }
  unset _review_theme_applied
  add-zsh-hook precmd sync_starship_appearance
fi
