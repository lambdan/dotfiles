# Shared zsh config. Don't symlink: source it from a local ~/.zshrc, and keep
# machine-specific things (nvm, direnv, extra PATHs) in that local file.
DOTFILES_ZSH="${${(%):-%x}:A:h}/zsh" # %x = path of this file

export ZSH="$HOME/.oh-my-zsh"
plugins=(colorize sublime)

# sets ZSH_THEME, so must load before oh-my-zsh
case "$OSTYPE" in
  darwin*) source "$DOTFILES_ZSH/macos.zsh" ;;
  linux*)  source "$DOTFILES_ZSH/linux.zsh" ;;
esac

zstyle ':omz:update' mode disabled
COMPLETION_WAITING_DOTS="true"
DISABLE_AUTO_UPDATE=true
DISABLE_UNTRACKED_FILES_DIRTY="true"
source "$ZSH/oh-my-zsh.sh"

# loads after oh-my-zsh, so these win over plugin aliases
source "$DOTFILES_ZSH/common.zsh"
