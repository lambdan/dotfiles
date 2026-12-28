# Loaded before oh-my-zsh
ZSH_THEME="lambda"
plugins+=(git)

# pbcopy/pbpaste equivalency
# sudo pacman -S xsel
alias pbcopy='xsel --clipboard --input'
alias pbpaste='xsel --clipboard --output'
