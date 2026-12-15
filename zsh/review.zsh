alias review='tuicr -w'

if [[ $OSTYPE == darwin* && -r "$HOME/.config/starship-light.toml" ]]; then
  autoload -Uz add-zsh-hook
  sync_starship_appearance() {
    if [[ $(defaults read -g AppleInterfaceStyle 2>/dev/null) == Dark ]]; then
      export STARSHIP_CONFIG="$HOME/.config/starship.toml"
    else
      export STARSHIP_CONFIG="$HOME/.config/starship-light.toml"
    fi
  }
  add-zsh-hook precmd sync_starship_appearance
fi
