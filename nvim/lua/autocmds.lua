require "nvchad.autocmds"

vim.cmd("command! CpRel call setreg('+', expand('%:p:.'))")
vim.keymap.set('n', '<leader>cp', '<cmd>CpRel<CR>', { desc = 'Copy relative path' })
-- Thêm vào lua/custom/init.lua
vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*",
  callback = function()
    vim.opt_local.scrollback = 100000
  end,
})
