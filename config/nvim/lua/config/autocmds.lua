-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")


vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("markdown_clean_view", { clear = true }),
  pattern = { "markdown", "markdown.mdx" },
  callback = function(event)
    vim.opt_local.spell = false
    vim.b[event.buf].completion = false
    vim.diagnostic.enable(false, { bufnr = event.buf })
  end,
})
