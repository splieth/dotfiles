#!/usr/bin/env zsh
# Set up (or update) this Mac from the dotfiles repo. Safe to run repeatedly.
#   ./setup.sh          link everything in home/ into $HOME via GNU stow
#   ./setup.sh --brew   additionally install everything from the Brewfile

set -euo pipefail

DOTFILES="${0:A:h}"
PACKAGE="home"
BACKUP_DIR="${HOME}/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

with_brew=false
for arg in "$@"; do
  case "$arg" in
    --brew) with_brew=true ;;
    -h|--help) sed -n '2,4s/^# \{0,1\}//p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg (see --help)" >&2; exit 1 ;;
  esac
done

info() { print -P "%F{blue}==>%f $*" }

# --- Homebrew --------------------------------------------------------------
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  info "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

if $with_brew; then
  info "Installing packages from Brewfile"
  brew bundle --file "${DOTFILES}/Brewfile"
fi

command -v stow >/dev/null || brew install stow

# gh extensions (not covered by the Brewfile)
if $with_brew && command -v gh >/dev/null; then
  gh extension list | grep -q 'gh poi' || gh extension install seachicken/gh-poi
fi

# --- oh-my-zsh -------------------------------------------------------------
if [[ ! -d "${HOME}/.oh-my-zsh" ]]; then
  info "Installing oh-my-zsh"
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# --- Dotfiles --------------------------------------------------------------
# stow refuses to replace real files, so move them to a backup first.
info "Linking ${PACKAGE}/ into ${HOME}"
cd "${DOTFILES}/${PACKAGE}"
for f in **/*(.DN); do
  target="${HOME}/${f}"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mkdir -p "${BACKUP_DIR}/${f:h}"
    mv "$target" "${BACKUP_DIR}/${f}"
    echo "    backed up ~/${f} -> ${BACKUP_DIR/#$HOME/~}/${f}"
  fi
done

# --no-folding: link single files, never whole directories, so tools that
# write into e.g. ~/.config/nvim or ~/.oh-my-zsh/custom don't write into the repo.
stow --no-folding --restow --dir "$DOTFILES" --target "$HOME" "$PACKAGE"

# --- Neovim ----------------------------------------------------------------
# Install plugins at the versions pinned in lazy-lock.json. Language servers
# and formatters are installed by Mason on the first interactive start.
if $with_brew && command -v nvim >/dev/null; then
  info "Installing Neovim plugins"
  nvim --headless "+Lazy! restore" +qa
fi

# --- iTerm2 ----------------------------------------------------------------
# The profile itself is the dynamic profile linked above; make it the default.
# iTerm2 keeps its own copy of this setting while running, so only write it
# when iTerm2 is closed.
ITERM_PROFILE_GUID="dotfiles-catppuccin-mocha"
if [[ "$(defaults read com.googlecode.iterm2 'Default Bookmark Guid' 2>/dev/null)" != "$ITERM_PROFILE_GUID" ]]; then
  if ps -axo comm= | grep -q '/iTerm.app/Contents/MacOS/iTerm2$'; then
    info "iTerm2 is running. Set the 'Dotfiles' profile as default yourself:"
    echo "    Settings → Profiles → select 'Dotfiles' → Other Actions… → Set as Default"
  else
    info "Making the 'Dotfiles' iTerm2 profile the default"
    defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "$ITERM_PROFILE_GUID"
  fi
fi

info "Done. Open a new shell to pick up the changes."
