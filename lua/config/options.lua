local vop = vim.opt
vop.number = true
vop.cursorline = true
vop.relativenumber = true
vop.shiftwidth = 3
vop.tabstop = 3
vop.expandtab = true
vop.clipboard:append("unnamedplus")
vop.termguicolors = true
vop.smartindent=true
vop.autoindent=true

vim.api.nvim_create_autocmd('TextYankPost', {
   group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
   callback = function()
      vim.highlight.on_yank()
   end,
})

