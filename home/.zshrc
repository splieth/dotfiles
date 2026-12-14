export ZSH="${HOME}/.oh-my-zsh"
ZSH_THEME="" # prompt comes from starship, see end of file

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

plugins=(brew docker gcloud git)

# Homebrew (sets HOMEBREW_PREFIX, PATH, MANPATH, ...)
eval "$(/opt/homebrew/bin/brew shellenv)"

# starship shows the active virtualenv itself
export VIRTUAL_ENV_DISABLE_PROMPT=1

# Extra completions from brew; oh-my-zsh runs compinit itself
FPATH="${HOMEBREW_PREFIX}/share/zsh-completions:${FPATH}"

# Source stuff
source "${ZSH}/oh-my-zsh.sh"

# matches case insensitive for lowercase
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# pasting with tabs doesn't perform completion
zstyle ':completion:*' insert-tab pending

# history settings
export HISTFILE=$HOME/.zsh_history
export HISTSIZE=950000
export SAVEHIST=950000
setopt BANG_HIST              # Treat the '!' character specially during expansion.
setopt EXTENDED_HISTORY       # Write the history file in the ":start:elapsed;command" format.
setopt HIST_BEEP              # Beep when accessing nonexistent history.
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first when trimming history.
setopt HIST_FIND_NO_DUPS      # Do not display a line previously found.
setopt HIST_IGNORE_ALL_DUPS   # Delete old recorded entry if new entry is a duplicate.
setopt HIST_IGNORE_DUPS       # Don't record an entry that was just recorded again.
setopt HIST_IGNORE_SPACE      # Don't record an entry starting with a space.
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks before recording entry.
setopt HIST_SAVE_NO_DUPS      # Don't write duplicate entries in the history file.
setopt HIST_VERIFY            # Don't execute immediately upon history expansion.
setopt INC_APPEND_HISTORY     # Write to the history file immediately, not when the shell exits.
setopt SHARE_HISTORY          # Share history between all sessions.

#options
set -o emacs
setopt CORRECT       #spelling corrector
setopt LOCAL_OPTIONS # allow functions to have local options
setopt LOCAL_TRAPS   # allow functions to have local traps
setopt NO_NOMATCH    # stop bailing on the command when it fails to match a glob pattern
setopt PROMPT_SUBST  # parameter expansion, command substitution and arithmetic expansion are performed in prompts
setopt RM_STAR_WAIT  # sanity check for 'rm *'

# zoxide: `z foo` jumps to the most used dir matching foo (`j` kept from autojump days)
eval "$(zoxide init zsh)"
alias j=z

# sops / age
export SOPS_AGE_KEY_FILE=~/.config/sops/age/keys.txt

# GO bin
export PATH="${PATH}:${HOME}/go/bin"

# mise: per-project tool versions (mise.toml, .terraform-version, .nvmrc, ...)
eval "$(mise activate zsh)"

# files
for file in ~/.{exports,aliases,functions}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;

# fzf: Ctrl-T files, Alt-C directories (Ctrl-R is taken over by atuin below)
export FZF_DEFAULT_COMMAND="fd --type f --hidden --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
export FZF_ALT_C_COMMAND="fd --type d --hidden --exclude .git"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always --icons=always {}'"
# Catppuccin Mocha, https://github.com/catppuccin/fzf
export FZF_DEFAULT_OPTS="--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a,border:#313244,label:#cdd6f4"
source <(fzf --zsh)

# atuin: searchable shell history on Ctrl-R (arrow up stays plain zsh history)
eval "$(atuin init zsh --disable-up-arrow)"

# The iTerm2 profile sends JetBrains-style ⌘/⌥ shortcuts as CSI u sequences
# for Neovim (see ~/.config/nvim/lua/config/keymaps.lua). Swallow them here so
# they don't end up as garbage on the command line.
_ignore_key() {}
zle -N _ignore_key
for seq in '[111;10u' '[101;9u' '[102;10u' '[97;10u' '[24;9~' '[98;9u' \
           '[18;3~' '[13;3u' '[108;11u' '[47;9u' '[115;9u'; do
  bindkey "\e${seq}" _ignore_key
done
unset seq

# Prompt
eval "$(starship init zsh)"

# Fish-like suggestions from history (accept with →)
source "${HOMEBREW_PREFIX}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Must be sourced last
source "${HOMEBREW_PREFIX}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
