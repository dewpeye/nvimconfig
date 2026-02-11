return{
   'nvim-treesitter/nvim-treesitter',
   branch = 'main',
   build = ':TSUpdate',
   config = function()
      require"nvim-treesitter.config".setup({
         install_dir = vim.fn.stdpath('data') .. '/site', 
         ensure_installed = {
            "lua",
            "python",
            "javascript",
            "cpp",
            "dart",
         },
         highlight= {enable = true},
         indent = {enable= true},
         auto_installer = true,
         autotag= {enable = true},
      })
   end
}
