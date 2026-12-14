-- Loaded on the VeryLazy event. LazyVim defaults: https://lazyvim.org/keymaps
--
-- JetBrains-style shortcuts on top of the LazyVim defaults.
-- ⌘ keys only reach Neovim because the iTerm2 profile sends them as CSI u
-- sequences, which Neovim reads as <D-…>. When adding one here, also add it to
--   home/Library/Application Support/iTerm2/DynamicProfiles/dotfiles.json
--   home/.zshrc (so the shell ignores it)

local map = vim.keymap.set

-- With TERM=xterm-256color, Neovim reports modified function keys by their
-- terminfo names (⇧F1-F12 = F13-F24, ⌥F1-F12 = F49-F60), so map both spellings.
local function fmap(mode, lhs, alias, rhs, opts)
  map(mode, lhs, rhs, opts)
  map(mode, alias, rhs, opts)
end

-- Navigation / search
map("n", "<D-O>", function() LazyVim.pick("files")() end, { desc = "Find file (⌘⇧O)" })
map("n", "<D-e>", function() Snacks.picker.recent() end, { desc = "Recent files (⌘E)" })
map("n", "<D-F>", function() LazyVim.pick("live_grep")() end, { desc = "Find in files (⌘⇧F)" })
map("n", "<D-A>", function() Snacks.picker.commands() end, { desc = "Find action (⌘⇧A)" })
map("n", "<D-F12>", function() Snacks.picker.lsp_symbols() end, { desc = "File structure (⌘F12)" })

-- Code
map("n", "<D-b>", function() Snacks.picker.lsp_definitions() end, { desc = "Go to definition (⌘B)" })
fmap("n", "<M-F7>", "<F55>", function() Snacks.picker.lsp_references() end, { desc = "Find usages (⌥F7)" })
fmap("n", "<S-F6>", "<F18>", vim.lsp.buf.rename, { desc = "Rename (⇧F6)" })
map({ "n", "x" }, "<M-CR>", vim.lsp.buf.code_action, { desc = "Show context actions (⌥⏎)" })
map({ "n", "x" }, "<M-D-l>", function() LazyVim.format({ force = true }) end, { desc = "Reformat code (⌘⌥L)" })
map("n", "<D-/>", "gcc", { remap = true, desc = "Comment line (⌘/)" })
map("x", "<D-/>", "gc", { remap = true, desc = "Comment selection (⌘/)" })
map("n", "<F2>", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next problem (F2)" })
fmap("n", "<S-F2>", "<F14>", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Previous problem (⇧F2)" })

-- Editing
map({ "n", "i", "x" }, "<D-s>", "<cmd>w<cr><esc>", { desc = "Save file (⌘S)" })
