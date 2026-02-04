return{
   'nvim-flutter/flutter-tools.nvim',
   lazy = false,
   dependencies = {
      'nvim-lua/plenary.nvim',
      'stevearc/dressing.nvim', -- optional for vim.ui.select
   },
   config = function ()
      require('flutter-tools').setup {}
      vim.keymap.set('n','<leader>fld',function ()
         vim.cmd('FlutterDevices')
         require('FTerm').run({'scrcpy','--max-size','1024','--bit-rate','4M','--max-fps','30'})
      end)
      vim.keymap.set('n','<leader>flh',':FlutterReload<CR>')
      vim.keymap.set('n','<leader>flR',':FlutterRestart<CR>')
      vim.keymap.set('n','<leader>flq',':FlutterQuit<CR>')
      vim.keymap.set('n','<leader>flr',function()
         vim.cmd('FlutterRun')
         require('FTerm').run({'scrcpy','--max-size','1024','--video-bit-rate','4M','--max-fps','30'})
      end)

   end,
   ft = 'dart'
}
