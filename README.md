# My Dotfiles

My Vis configuration, wallpapers, and maintenance script for Arch Linux and CachyOS.

## Contents

| Path | Description |
| --- | --- |
| [`.config/vis/`](.config/vis/) | Vis settings and plugins |
| [`Pictures/wallpapers/`](Pictures/wallpapers/) | Desktop wallpapers |
| [`scripts/arch-sysmaintenance.sh`](scripts/arch-sysmaintenance.sh) | Interactive system cleanup script |

## Installation

### 1. Create a Git alias

Open a Bash or Zsh terminal with Git installed. The `config` alias keeps Git's
repository in `~/.cfg` and uses your home directory as the working tree.

```bash
cd ~
alias config='/usr/bin/git --git-dir="$HOME/.cfg" --work-tree="$HOME"'
```

Add the alias to `~/.bashrc` or `~/.zshrc` to keep it across sessions.

### 2. Clone the repository

```bash
echo '.cfg' >> ~/.gitignore
git clone --bare https://github.com/echosudos/dotfiles.git "$HOME/.cfg"
```

### 3. Restore the dotfiles

> [!NOTE]
> If Git reports that checkout would overwrite existing files, move those
> files to a backup directory and retry `config checkout`.

```bash
config checkout
config submodule update --init --recursive
config config --local status.showUntrackedFiles no
```

The submodule command installs `vis-plug`. The last command keeps unrelated
files in your home directory out of `config status`.

### 4. Install Vis and its dependencies

```bash
sudo pacman -S --needed vis vis-lexers
```

The `vis-lexers` package includes syntax highlighting support and pulls in
`lua-lpeg`. Open Vis to install the configured plugins automatically, then
run `:plug-list` inside Vis to check them.

## Credits

- [Atlassian's guide to managing dotfiles](https://www.atlassian.com/git/tutorials/dotfiles) — bare Git repository setup
- [kurealnum/dotfiles](https://github.com/kurealnum/dotfiles) — system maintenance script
- Wallpapers collected from various sources. Original credits unknown.
