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
- rclone (cloud storage sync)
- pnpm (standalone install) and Node.js 24 via `pnpm runtime`
- container (Apple's native Linux container runtime)
- GUI Applications:
  - **Productivity & Utilities**:
    - RayCast (launcher)
    - macsyzones (window manager)
    - Alt-Tab (window switcher)
    - Shottr (screenshot)
    - Logi Options+ (input devices)
  - **Development Tools**:
    - Visual Studio Code (code editor)
    - Ghostty (terminal emulator)
    - UDEV Gothic NF (programming font)
    - Google Japanese IME
    - Claude (desktop app)
  - **Cloud Storage**:
    - Google Drive
    - Proton Drive
  - **Media**:
    - Mp3tag
    - Insta360 Studio / Insta360 Link Controller
  - **Fitness**:
    - Zwift
  - **Browsers**:
    - Google Chrome
  - **Communication**:
    - Slack
    - Discord
  - **Password Manager**:
    - 1Password
    - 1Password CLI (`op`)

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
3. Configure macOS defaults (mouse scaling, Dock autohide and its delay)
4. Create symlinks for dotfiles in your home directory
5. Backup existing dotfiles to `~/.dotbackup`

After installation:

- Restart your terminal or run `source ~/.zshrc`
- Set up 1Password (see below) before signing in to other services
- Authenticate Claude Code CLI: Run `claude` and follow the OAuth authentication flow (requires Claude Pro/Max or active billing)
- Grant necessary permissions to GUI applications (MacsyZones, Alt-Tab, Shottr, Logi Options+)
- Configure RayCast and other applications according to your preferences

### 1Password

1. Open 1Password and sign in with the Setup Code from another device, or with the Secret Key in your Emergency Kit and your account password
2. Turn on Touch ID in the 1Password settings
3. Turn on **Settings > Developer > Integrate with 1Password CLI**
4. Open a new terminal, run `op vault list`, approve the prompt, and confirm that your vaults are listed

See the [1Password CLI documentation](https://developer.1password.com/docs/cli/get-started/) for details.

## Configuration

### Shell

- `.zshrc` - Main zsh configuration
- `.zprofile` - Login shell configuration
- `~/.zshrc.local` - Machine-specific settings (not tracked)

### Git

- `.gitconfig` - Git user configuration
- `.config/git/ignore` - Global gitignore patterns

### Terminal

- `.config/ghostty/config.ghostty` - Ghostty configuration

## Notes

- Uses system default color scheme (no custom terminal colors)
- Homebrew is installed to `/opt/homebrew` (Apple Silicon) or `/usr/local` (Intel)
- GUI applications and `container` are skipped in CI environments by setting `CI=true`
- Claude Code CLI requires authentication after installation (Claude Pro/Max subscription or active billing)

## Development

This repository includes CI testing on macOS (GitHub Actions).

## License

Personal dotfiles - use at your own discretion
