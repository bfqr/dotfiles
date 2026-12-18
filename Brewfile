profile = ENV.fetch("DOTFILES_ONLY", "base")

if %w[base all].include?(profile)
  %w[zoxide starship fzf ripgrep tree tig git gh].each { |tool| brew tool }
end

if %w[nvim review all].include?(profile)
  brew "neovim"
  brew "ripgrep" if profile == "nvim"
end

if %w[review all].include?(profile)
  brew "git-delta"
  brew "tuicr"
  brew "lazygit"
end
