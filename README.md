# dotfiles

takagen's dotfiles for macOS (zsh).

Console theme by Codespaces default.

![CI](https://github.com/gentksb/dotfiles/workflows/CI/badge.svg)

Work environment settings for WSL2 (Ubuntu) are managed in a separate repository (dotfiles-work).

## Supported Platform

- **macOS** (Apple Silicon / Intel). `container` requires Apple Silicon and macOS 26 or later.

## Features

- Homebrew package manager (auto-installed)
- Git configuration with gh credential helper
- direnv
- fzf (fuzzy finder)
- Codespaces-style zsh prompt
- GitHub CLI (gh)
- jq (JSON processor)
- uv (Python package manager)
- container (Apple's native Linux container runtime)
- GUI Applications:
  - **Productivity & Utilities**:
    - RayCast (launcher)
    - macsyzones (window manager)
    - Alt-Tab (window switcher)
  - **Development Tools**:
    - Visual Studio Code (code editor)
    - Ghostty (terminal emulator)
    - UDEV Gothic NF (programming font)
    - Google Japanese IME
  - **Browsers**:
    - Google Chrome
  - **Communication**:
    - Slack
    - Discord
  - **Password Manager**:
    - Bitwarden

### Development Environment

- **Node.js**: Managed via pnpm
- **Python**: Managed via uv
- **Containers**: `container` command (no Docker)

## Installation

```bash
git clone https://github.com/gentksb/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installation script will:

1. Install Homebrew (if not already installed)
2. Install all CLI tools and GUI applications
3. Configure macOS defaults (mouse scaling, Dock autohide delay)
4. Create symlinks for dotfiles in your home directory
5. Backup existing dotfiles to `~/.dotbackup`

After installation:

- Restart your terminal or run `source ~/.zshrc`
- Authenticate Claude Code CLI: Run `claude` and follow the OAuth authentication flow (requires Claude Pro/Max or active billing)
- Grant necessary permissions to GUI applications (Karabiner-Elements, Rectangle)
- Configure RayCast and other applications according to your preferences

## Configuration

### Shell

- `.zshrc` - Main zsh configuration
- `.zprofile` - Login shell configuration
- `~/.zshrc.local` - Machine-specific settings (not tracked)

### Git

- `.gitconfig` - Git user configuration
- `.config/git/ignore` - Global gitignore patterns

## Notes

- Uses system default color scheme (no custom terminal colors)
- Homebrew is installed to `/opt/homebrew` (Apple Silicon) or `/usr/local` (Intel)
- GUI applications and `container` are skipped in CI environments by setting `CI=true`
- Claude Code CLI requires authentication after installation (Claude Pro/Max subscription or active billing)

## Development

This repository includes CI testing on macOS (GitHub Actions).

## License

Personal dotfiles - use at your own discretion
