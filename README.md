# dotfiles

## New machine

1. Install: [oh-my-zsh](https://ohmyz.sh), `fzf`, `zoxide` and `jq`
    - On Linux: also install `xsel`
    - On macOS: also install [zsh-nvm](https://github.com/lukechilds/zsh-nvm)

2. Make stubs to call these dotfiles:

```sh
echo 'source .../dotfiles/.zshrc' > ~/.zshrc
echo 'source .../dotfiles/.vimrc' > ~/.vimrc
```
