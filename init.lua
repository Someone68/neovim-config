-- This file simply bootstraps the installation of Lazy.nvim and then calls other files for execution
-- This file doesn't necessarily need to be touched, BE CAUTIOUS editing this file and proceed at your own risk.
local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  -- stylua: ignore
  local result = vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
  if vim.v.shell_error ~= 0 then
    -- stylua: ignore
    vim.api.nvim_echo({ { ("Error cloning lazy.nvim:\n%s\n"):format(result), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
    vim.fn.getchar()
    vim.cmd.quit()
  end
end

vim.opt.rtp:prepend(lazypath)

-- validate that lazy is available
if not pcall(require, "lazy") then
  -- stylua: ignore
  vim.api.nvim_echo({ { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
  vim.fn.getchar()
  vim.cmd.quit()
end

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")

require "lazy_setup"
require "polish"

vim.lsp.config('bacon-ls', {
  cmd = { 'bacon-ls' },
  filetypes = { 'rust' },
  root_markers = { 'Cargo.toml' },
  init_options = {
    cargo = { updateOnInsert = true },
  },
  on_attach = function(client)
    vim.diagnostic.config(
      { update_in_insert = false },
      vim.lsp.diagnostic.get_namespace(client.id)
    )
  end,
  settings = {
    bacon_ls = {
      backend = 'cargo',
      cargo = {
        command = 'check',
        separateChildDiagnostics = true,
        updateOnInsertDebounceMillis = 500,
      },
    },
  },
})
vim.lsp.enable('bacon-ls')

vim.diagnostic.config({ update_in_insert = true })
