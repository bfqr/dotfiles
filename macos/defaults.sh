#!/usr/bin/env bash
set -euo pipefail

[[ $OSTYPE == darwin* ]] || { echo "Réglages réservés à macOS." >&2; exit 1; }

# Sauvegarde les valeurs précédentes des seules clés modifiées.
mkdir -p "$HOME/.dotfiles-backups"
backup=$(mktemp -d "$HOME/.dotfiles-backups/macos-$(date +%Y%m%d-%H%M%S)-XXXXXX")
restore="$backup/restore.sh"
printf '#!/usr/bin/env bash\nset -euo pipefail\n' > "$restore"

set_pref() {
  local domain=$1 key=$2 type=$3 value=$4 previous
  if previous=$(defaults read "$domain" "$key" 2>/dev/null); then
    printf 'defaults write %q %q %q %q\n' "$domain" "$key" "$type" "$previous" >> "$restore"
  else
    printf 'defaults delete %q %q 2>/dev/null || true\n' "$domain" "$key" >> "$restore"
  fi
  defaults write "$domain" "$key" "$type" "$value"
}

# Dock : disposition actuelle et apparition sans délai.
set_pref com.apple.dock autohide -bool true
set_pref com.apple.dock autohide-delay -float 0
set_pref com.apple.dock autohide-time-modifier -float 0.4
set_pref com.apple.dock orientation -string bottom
set_pref com.apple.dock tilesize -float 50
set_pref com.apple.dock magnification -bool false
set_pref com.apple.dock minimize-to-application -bool true
set_pref com.apple.dock mru-spaces -bool false

# Répétition rapide du clavier et vitesse du pointeur.
set_pref NSGlobalDomain KeyRepeat -int 1
set_pref NSGlobalDomain InitialKeyRepeat -int 10
set_pref NSGlobalDomain com.apple.mouse.scaling -float 1.5
set_pref NSGlobalDomain com.apple.trackpad.scaling -float 1.5

printf 'killall Dock 2>/dev/null || true\n' >> "$restore"
killall Dock 2>/dev/null || true
echo "Réglages macOS appliqués. Restauration : bash \"$restore\""
echo "Certains réglages clavier/pointeur nécessitent une reconnexion de session."
