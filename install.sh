#!/usr/bin/env bash
set -ue

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_homebrew() {
  if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    if [[ -f "/opt/homebrew/bin/brew" ]]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -f "/usr/local/bin/brew" ]]; then
      eval "$(/usr/local/bin/brew shellenv)"
    fi
  else
    echo "Homebrew is already installed"
  fi
}

install_packages() {
  echo "Installing Homebrew packages..."

  if [ -z "${CI:-}" ]; then
    brew bundle --file="$SCRIPT_DIR/Brewfile"
  else
    echo "Skipping GUI applications and macOS 26+ packages in CI environment"
    HOMEBREW_BUNDLE_BREW_SKIP="container" \
    HOMEBREW_BUNDLE_CASK_SKIP="$(awk '/^cask /{gsub(/"/, "", $2); printf "%s ", $2}' "$SCRIPT_DIR/Brewfile")" \
      brew bundle --file="$SCRIPT_DIR/Brewfile"
  fi

  "$(brew --prefix)/opt/fzf/install" --all

  if [ ! -f "$HOME/.bun/bin/bun" ]; then
    curl -fsSL https://bun.sh/install | bash
  fi

  install_pnpm
}

install_pnpm() {
  export PNPM_HOME="$HOME/Library/pnpm"
  export PATH="$PNPM_HOME/bin:$PNPM_HOME:$PATH"

  if ! command -v pnpm &> /dev/null; then
    echo "Installing pnpm..."
    curl -fsSL https://get.pnpm.io/install.sh | env PNPM_NO_MODIFY_PATH=1 sh -
  fi

  if ! command -v node &> /dev/null; then
    pnpm runtime set node 24 --global --yes
  fi
}

configure_macos_defaults() {
  echo "Configuring macOS defaults..."
  defaults write -g com.apple.mouse.scaling -float 1.5
  defaults write com.apple.dock autohide -bool true
  defaults write com.apple.dock autohide-delay -int 0
  killall Dock
  echo "macOS defaults configured"
}

link_to_homedir() {
  echo "Backing up old dotfiles..."
  mkdir -p "$HOME/.dotbackup"

  for dotfile in "$SCRIPT_DIR"/.??* ; do
    local basename_file
    basename_file=$(basename "$dotfile")

    case "$basename_file" in
      .git|.github|.claude|.gitignore) continue ;;
    esac

    if [[ -L "$HOME/$basename_file" ]]; then
      rm -f "$HOME/$basename_file"
    fi

    if [[ -e "$HOME/$basename_file" ]]; then
      mv "$HOME/$basename_file" "$HOME/.dotbackup"
    fi

    ln -snf "$dotfile" "$HOME"
    echo "Linked: $dotfile"
  done

  local statusline="$SCRIPT_DIR/.claude/statusline-command.sh"
  if [ -f "$statusline" ]; then
    mkdir -p "$HOME/.claude"
    ln -snf "$statusline" "$HOME/.claude/statusline-command.sh"
    echo "Linked: $statusline"
  fi
}

main() {
  install_homebrew
  install_packages
  configure_macos_defaults
  link_to_homedir

  echo -e "\e[1;36m Install completed!!!! \e[m"
  echo ""
  echo "Please restart your shell or run: source ~/.zshrc"
  echo ""
  echo "macOS specific notes:"
  echo "  - Homebrew has been installed"
  if [ -z "${CI:-}" ]; then
    echo "  - GUI applications have been installed via Homebrew Cask"
    echo "  - Sign in to 1Password, then turn on Settings > Developer > Integrate with 1Password CLI"
    echo "  - Claude Code CLI need to installed manually (requires authentication)"
    echo "  - You may need to grant permissions to some applications (MacsyZones, Alt-Tab, Shottr, Logi Options+)"
    echo "  - Consider configuring Raycast according to your preferences"
  else
    echo "  - GUI applications and Claude Code CLI were skipped (CI environment)"
  fi
}

main
