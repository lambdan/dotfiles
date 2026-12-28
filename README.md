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

## KWin scripts (KDE Plasma 6)

`minimize-others`: `Meta+X` toggles hiding everything except the active window (other windows, desktop, panels and title bar), leaving it on a black background.

```sh
mkdir -p ~/.local/share/kwin/scripts
ln -s .../dotfiles/kwin/minimize-others ~/.local/share/kwin/scripts/
```

Then enable it in System Settings → Window Management → KWin Scripts.
