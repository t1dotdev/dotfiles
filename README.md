# dotfiles

My macOS setup, managed with [chezmoi](https://www.chezmoi.io).

## New Mac

1. Install [Homebrew](https://brew.sh).

2. Trust the packages that are not in Homebrew itself. Homebrew refuses to load them otherwise.

```zsh
export XDG_CONFIG_HOME=~/.config
brew trust --cask nikitabobko/tap/aerospace
brew trust --formula oven-sh/bun/bun felixkratz/formulae/borders
```

3. Install the packages.

```zsh
brew install neovim node python@3.13 rust ripgrep chezmoi starship zoxide zsh-syntax-highlighting tmux lazygit yazi opencode herdr oven-sh/bun/bun felixkratz/formulae/borders
brew install --cask ghostty nikitabobko/tap/aerospace omniwm@canary karabiner-elements raycast shortcat claude-code font-jetbrains-mono-nerd-font
```

4. Load the config.

```zsh
chezmoi init --apply https://github.com/t1dotdev/dotfiles.git
exec zsh
```

The paths in `.zshrc` are for Apple Silicon. On an Intel Mac, change `/opt/homebrew` to `/usr/local`.

## Mac that already has these dotfiles

```zsh
brew install zsh-syntax-highlighting starship zoxide
chezmoi update --init
exec zsh
```

If the Mac used the old zsh4humans setup, also delete `~/.zshenv`. chezmoi does not manage that file, and it still loads zsh4humans.

## Save a change

```zsh
chezmoi add ~/.zshrc
chezmoi cd
git add -A && git commit -m "update" && git push
```

## Shell

zsh with a [Starship](https://starship.rs) prompt, no plugin manager.

| Command | What it does |
| --- | --- |
| `ls`, `ls folder` | Files as a table. With flags or in a pipe it is the normal `ls` |
| `ip` | Network addresses as a table |
| `cd name` | Jumps to a folder you have visited before, from anywhere (zoxide) |
| `cdi name` | The same, but you pick from a list. Needs `fzf` |
| `c` `o` | claude, opencode |
| `n` `g` `y` | nvim, lazygit, yazi |

## What is inside

| Config | For |
| --- | --- |
| `.zshrc`, `starship` | Shell and prompt |
| `ghostty`, `rex` | Terminals |
| `tmux`, `herdr` | Terminal multiplexers |
| `nvim`, `yazi`, `opencode` | Editor, file manager, coding agent |
| `aerospace`, `omniwm` | Tiling window managers |
| `karabiner` | Keyboard remapping |
| `wiz` | Light presets |
| `nushell` | Old shell, kept for reference |
