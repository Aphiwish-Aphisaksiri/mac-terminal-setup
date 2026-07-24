#!/usr/bin/env bash
#
# mac-terminal-setup — one-shot terminal bootstrap for a fresh Mac.
#
# Reproduces the exact terminal setup:
#   - Homebrew
#   - Oh My Zsh
#   - zsh-autosuggestions, zsh-syntax-highlighting, fzf, powerlevel10k
#   - Meslo LG Nerd Font
#   - the .zshrc from this repo
#
# Usage (from a clone of this repo):
#   ./install.sh
#
# Or one-liner on a brand-new machine (no clone needed):
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/<you>/mac-terminal-setup/main/install.sh)"

set -euo pipefail

# ------------------------------------------------------------------
#  Helpers
# ------------------------------------------------------------------
BOLD="$(tput bold 2>/dev/null || true)"
GREEN="$(tput setaf 2 2>/dev/null || true)"
YELLOW="$(tput setaf 3 2>/dev/null || true)"
BLUE="$(tput setaf 4 2>/dev/null || true)"
RESET="$(tput sgr0 2>/dev/null || true)"

info()  { printf "%s==>%s %s\n" "${BLUE}${BOLD}" "${RESET}" "$*"; }
ok()    { printf "%s  ✓%s %s\n" "${GREEN}" "${RESET}" "$*"; }
warn()  { printf "%s  !%s %s\n" "${YELLOW}" "${RESET}" "$*"; }

# Resolve the directory this script lives in (so we can find .zshrc / .p10k.zsh
# even when the script is run from elsewhere). Falls back to $PWD when piped.
if [[ -n "${BASH_SOURCE:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
  SCRIPT_DIR="$PWD"
fi

# ------------------------------------------------------------------
#  0. Sanity check — macOS only
# ------------------------------------------------------------------
if [[ "$(uname)" != "Darwin" ]]; then
  echo "This script is for macOS only." >&2
  exit 1
fi

# ------------------------------------------------------------------
#  1. Xcode Command Line Tools (needed by Homebrew / git)
# ------------------------------------------------------------------
if ! xcode-select -p >/dev/null 2>&1; then
  info "Installing Xcode Command Line Tools (a dialog may appear)…"
  xcode-select --install || true
  echo "Complete the Command Line Tools install, then re-run this script."
  # If they're mid-install, we can't reliably continue, so bail politely.
  if ! xcode-select -p >/dev/null 2>&1; then
    exit 0
  fi
else
  ok "Xcode Command Line Tools already installed."
fi

# ------------------------------------------------------------------
#  2. Homebrew
# ------------------------------------------------------------------
if ! command -v brew >/dev/null 2>&1; then
  info "Installing Homebrew…"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  ok "Homebrew already installed."
fi

# Load brew into this shell (Apple Silicon vs Intel).
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ------------------------------------------------------------------
#  3. Oh My Zsh (unattended)
# ------------------------------------------------------------------
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  info "Installing Oh My Zsh…"
  # RUNZSH=no  -> don't drop into a new shell
  # KEEP_ZSHRC=yes -> don't overwrite an existing .zshrc (we manage it ourselves)
  RUNZSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  ok "Oh My Zsh already installed."
fi

# ------------------------------------------------------------------
#  4. Homebrew packages (formulae) + font (cask)
# ------------------------------------------------------------------
FORMULAE=(zsh-autosuggestions zsh-syntax-highlighting fzf powerlevel10k)
info "Installing shell tools: ${FORMULAE[*]}"
brew install "${FORMULAE[@]}"

info "Installing Meslo LG Nerd Font…"
brew install --cask font-meslo-lg-nerd-font

# ------------------------------------------------------------------
#  5. Link dotfiles (back up any existing ones first)
# ------------------------------------------------------------------
timestamp="$(date +%Y%m%d-%H%M%S)"

link_dotfile() {
  local src="$1" dest="$2"
  [[ -f "$src" ]] || return 0
  if [[ -e "$dest" || -L "$dest" ]]; then
    warn "Backing up existing $dest -> ${dest}.backup-${timestamp}"
    mv "$dest" "${dest}.backup-${timestamp}"
  fi
  ln -s "$src" "$dest"
  ok "Linked $dest -> $src"
}

info "Linking dotfiles from $SCRIPT_DIR"
link_dotfile "$SCRIPT_DIR/.zshrc"   "$HOME/.zshrc"
link_dotfile "$SCRIPT_DIR/.p10k.zsh" "$HOME/.p10k.zsh"   # only if present in repo

# ------------------------------------------------------------------
#  6. Done
# ------------------------------------------------------------------
echo
ok "${BOLD}Terminal setup complete!${RESET}"
echo
echo "Next steps:"
echo "  1. Set your terminal's font to \"MesloLGS Nerd Font\":"
echo "       • Apple Terminal / iTerm2 / Warp: Settings → Profile → Font"
echo "       • VS Code:  \"terminal.integrated.fontFamily\": \"MesloLGS Nerd Font\""
echo "  2. Restart your terminal (or run:  exec zsh )"
if [[ ! -f "$SCRIPT_DIR/.p10k.zsh" ]]; then
  echo "  3. The Powerlevel10k wizard will launch automatically the first time."
  echo "     (Or run  p10k configure  anytime to redesign the prompt.)"
fi
