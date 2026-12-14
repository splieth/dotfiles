# dotfiles

```sh
git clone <this repo> ~/Projects/personal/dotfiles
cd ~/Projects/personal/dotfiles
./setup.sh --brew   # first time: Homebrew, Brewfile, oh-my-zsh, symlinks
./setup.sh          # afterwards: just (re)create the symlinks
```

## Layout

| Path       | What                                                                      |
| ---------- | ------------------------------------------------------------------------- |
| `home/`    | Everything that belongs in `$HOME`. Symlinked file by file with GNU stow. |
| `Brewfile` | Homebrew formulae, casks and App Store apps.                              |
| `setup.sh` | Idempotent setup script.                                                  |

Files in `$HOME` are symlinks into this repo, so editing `~/.zshrc` edits the
repo. Real files that would be replaced are moved to `~/.dotfiles-backup/<timestamp>/`
first.

To add a new dotfile, move it to the same relative path under `home/` and run
`./setup.sh`.

## iTerm2

The iTerm2 profile "Dotfiles" (Catppuccin Mocha, JetBrains Mono Nerd Font,
⌥←/→ word jumps, ⌘←/→ line start/end, ⌥⌫/⌘⌫ delete word/line) is a
[dynamic profile](https://iterm2.com/documentation-dynamic-profiles.html) in
`home/Library/Application Support/iTerm2/DynamicProfiles/dotfiles.json`.
If an edit doesn't show up (iTerm2 watches the folder, the file is a
symlink), restart iTerm2.

## Neovim

`vim` is an alias for Neovim with [LazyVim](https://lazyvim.org)
(`home/.config/nvim`), LSP for Go, Python, TypeScript, Terraform, YAML (with
Kubernetes schemas), Docker, JSON and Bash. Press `Space` and wait to see all
LazyVim shortcuts. `Space e` opens the file tree, `Space gg` opens lazygit.

JetBrains-style shortcuts (the ⌘ keys work only in the iTerm2 "Dotfiles"
profile, which sends them to Neovim):

| Shortcut | Action         | Shortcut | Action                |
| -------- | -------------- | -------- | --------------------- |
| ⌘⇧O      | Find file      | ⌘B       | Go to definition      |
| ⌘E       | Recent files   | ⌥F7      | Find usages           |
| ⌘⇧F      | Find in files  | ⇧F6      | Rename                |
| ⌘⇧A      | Find action    | ⌥⏎       | Context actions       |
| ⌘F12     | File structure | ⌘⌥L      | Reformat code         |
| ⌘/       | Comment line   | F2 / ⇧F2 | Next/previous problem |
| ⌘S       | Save           |          |                       |

To add one, change all three places: `home/.config/nvim/lua/config/keymaps.lua`,
the "Keyboard Map" in the iTerm2 profile and the ignore list in `home/.zshrc`.

## Shell tools

| Command                 | Tool              | Notes                                                          |
| ----------------------- | ----------------- | -------------------------------------------------------------- |
| `ls`, `ll`, `la`, `lt`  | eza               | `lt` is a two-level tree, `ll` shows git status                |
| `cat`                   | bat               | plain output when piped; `command cat` for the original        |
| `man`                   | bat as `MANPAGER` | syntax-highlighted man pages                                   |
| Ctrl-R                  | atuin             | history search; ↑ stays plain zsh history                      |
| Ctrl-T / Alt-C          | fzf + fd          | files / directories, with bat and eza previews                 |
| `z`, `j`                | zoxide            | jump to frequently used directories                            |
| `rg`, `fd`              | ripgrep, fd       | grep / find replacements                                       |
| `btop`, `dust`, `doggo` | –                 | top, du and dig replacements                                   |
| `lazydocker`, `lazygit` | –                 | TUIs for Docker and git                                        |
| `gh poi`                | gh extension      | delete local branches whose PR was merged (also squash merges) |
| `trash`                 | macOS built-in    | `rm` with a way back                                           |

Helper functions (`home/.functions`):

| Function                       | What it does                                           |
| ------------------------------ | ------------------------------------------------------ |
| `fkill [signal]`               | pick processes with fzf and kill them                  |
| `port [n] [-k]`                | list listening ports, show (and kill) who uses `n`     |
| `gclone owner/repo\|url [dir]` | clone (GitHub via SSH for `owner/repo`) and cd into it |
| `mkd dir`                      | mkdir -p and cd                                        |
| `status url`                   | HTTP status code only                                  |

Everything uses Catppuccin Mocha to match the iTerm2 profile.

## Git signing and SSH

SSH keys live in 1Password (item "GitHub (Git signing + SSH)"), served by the
1Password SSH agent (`home/.ssh/config`). Every commit and tag is signed with
that key via `op-ssh-sign`. 1Password then asks for Touch ID. Requires 1Password →
Settings → Developer → "Use the SSH agent". The key is registered on GitHub
for both authentication and signing.
