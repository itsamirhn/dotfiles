# dotfiles

[chezmoi](https://chezmoi.io) dotfiles for Fedora and Arch Linux.

## Setup

With `git` and `curl` installed:

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin -t v2.75.0 -- init -S ~/w/dotfiles itsamirhn
~/.local/bin/chezmoi diff
~/.local/bin/chezmoi apply
```

Review the diff before applying: the scripts use `sudo`.

Then:

1. Set up [1Password](https://support.1password.com/install-linux/), turn on **Settings > Developer > Use the SSH agent** and run `chezmoi apply`.
2. `chsh -s "$(command -v zsh)"` and `sudo tailscale up`.

## Use

- Edit: `chezmoi edit --apply ~/.zshrc`
- Sync: `chezmoi update` (`-R` also pulls Neovim)
- Change versions or Flatpak apps (Fedora only): edit `home/.chezmoidata.toml`, then `chezmoi apply`
- Machine-only settings: put them in `~/.zshrc.local` and `~/.ssh/config.d/`, which stay out of this repo
- Neovim: edit, commit and push in `~/w/nvim`
