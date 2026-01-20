return {

   {"folke/which-key.nvim"},
   {
      'windwp/nvim-autopairs',
      event= 'InsertEnter',
      config=true
   },
   {
      'nvim-lualine/lualine.nvim',
      dependencies={'nvim-tree/nvim-web-devicons'},
      opts={
         theme = "tokyonight"
      },
   },
   {
      'brenoprata10/nvim-highlight-colors',
      config = function()
         require('nvim-highlight-colors').setup({})
   	end
   },
   {"xiyaowong/transparent.nvim"}
}
