-- Bash/sh: LSP and shellcheck (shfmt formatting is a LazyVim default)
return {
  { "neovim/nvim-lspconfig", opts = { servers = { bashls = {} } } },
  { "mason-org/mason.nvim", opts = { ensure_installed = { "shellcheck" } } },
  { "mfussenegger/nvim-lint", opts = { linters_by_ft = { sh = { "shellcheck" } } } },
}
