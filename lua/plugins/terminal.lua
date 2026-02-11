return{
   {
      'numToStr/FTerm.nvim',
      config = function()
         local width = vim.api.nvim_win_get_width(0)
         local height = vim.api.nvim_win_get_height(0)
         require('FTerm').setup({
            border = "solid",
            dimensions = {height = 0.4,width = 1,x=width/3,y=height/3},
         })
         vim.keymap.set('n', '<A-t>', '<CMD>lua require("FTerm").toggle()<CR>')
         vim.keymap.set('t', '<A-t>', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>')

         local runners = { lua = 'lua', javascript = 'node', python = "python3"  }
         vim.keymap.set('n', '<C-p>', '<cmd>!python3 %<CR>', { noremap = false, silent = true })
         vim.keymap.set('n', '<leader><Enter>', function()
            local buf = vim.api.nvim_buf_get_name(0)
            local ftype = vim.filetype.match({ filename = buf })
            local exec = runners[ftype]
            if exec ~= nil then
               require('FTerm').scratch({ cmd = { exec, buf } })
            end
         end)

         --cpp-runner
         vim.keymap.set('n','<leader>cc',function ()
            vim.cmd('w')
            local fterm=require('FTerm')
            local buf = vim.api.nvim_buf_get_name(0)
            local ftype = vim.filetype.match({ filename = buf })
            if (ftype == 'cpp') then
               local buf_par= string.sub(buf,1,-5)
               fterm.run({'crun',buf_par})
            elseif (ftype == 'python') then
               fterm.run({'python3',buf})
            elseif (ftype == 'dart') then
               fterm.run({'dart','run',buf}) 
            end
         end)
      end
   },--[[
   {
      'akinsho/toggleterm.nvim', version = "*",
      opts = {
         --open_mapping =,
         direction="horizontal",
         size = 10,
      }
   },]]--
   -- Set a keymap to toggle the floating terminal
   --[[vim.api.nvim_set_keymap("n", "<leader>tt", "<Cmd>ToggleTerm<CR>", {noremap = true, silent = true}),
   vim.api.nvim_set_keymap("t", "<leader>tt", "<C-\\><C-n><Cmd>ToggleTerm<CR>", {noremap = true, silent = true})
   vim.api.nvim_create_autocmd("TermOpen",{
      group= vim.api.nvim_create_augroup('custom-term-open',{clear=true}),
      callback = function ()
         vim.opt.number = false
         vim.opt.relativenumber = false
      end,
   })]]--
}

