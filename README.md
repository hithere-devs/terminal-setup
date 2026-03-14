# Terminal Setup

Portable snapshot of the current macOS terminal setup.

## What this includes

- Zsh config with Oh My Zsh, fzf, zoxide, atuin, direnv, starship, eza, lazygit, tldr, btop, and related aliases
- Ghostty config with JetBrains Mono, Catppuccin Mocha colors, tabs-style titlebar, and blur/transparency
- Apple Terminal Catppuccin Mocha profile
- cmux wrapper appearance defaults used on this machine
- Homebrew package manifest for the terminal toolchain

## Managed files

- `configs/zsh/.zshrc`
- `configs/ghostty/config.ghostty`
- `configs/apple-terminal/catppuccin-mocha.terminal`
- `Brewfile`
- `scripts/install-packages.sh`
- `scripts/apply-configs.sh`
- `scripts/apply-cmux-macos.sh`

## Packages in use

- `atuin`
- `bat`
- `btop`
- `direnv`
- `eza`
- `fd`
- `fzf`
- `git-delta`
- `ghostty`
- `lazygit`
- `nvm`
- `ripgrep`
- `starship`
- `thefuck`
- `tldr`
- `zellij`
- `zoxide`
- `zsh-autosuggestions`
- `zsh-syntax-highlighting`
- `oh-my-zsh`

## Replicate on a new Mac

1. Install Homebrew.
2. Run `./scripts/install-packages.sh`.
3. Run `./scripts/apply-configs.sh`.
4. Run `./scripts/apply-cmux-macos.sh` if you use cmux.
5. Import the Apple Terminal profile by opening `configs/apple-terminal/catppuccin-mocha.terminal`.
6. Restart your terminal apps, then run `source ~/.zshrc`.

## Notes

- `cmux` session JSON is not tracked because it is machine and session specific.
- The zsh config contains machine-specific paths for Android SDK, Java, Bun, and the `dev` alias. Adjust them if the destination machine differs.
- Ghostty is installed via Homebrew cask, but the exact JetBrains Mono font availability may still need to be handled separately.
