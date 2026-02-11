return {
   {"folke/which-key.nvim"},
   {
      'windwp/nvim-autopairs',
      event= 'InsertEnter',
      config= function()
         require("nvim-autopairs").setup({
            check_ts = true,
            enable_check_bracket_line = true,
            map_cr=true,
         })
      end,
   },
   {
      'nvim-lualine/lualine.nvim',
      dependencies={'nvim-tree/nvim-web-devicons'},
      opts={
         theme = "catppuccin-mocha"
      },
   },
   {
      'brenoprata10/nvim-highlight-colors',
      config = function()
         require('nvim-highlight-colors').setup({})
      end
   },
   {
      "dstein64/vim-startuptime"
   },
   {
      "vyfor/cord.nvim",
      build=":Cord update"
   }

}
