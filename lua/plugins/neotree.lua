return {
   {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      dependencies = {
         "nvim-lua/plenary.nvim",
         "MunifTanjim/nui.nvim",
         "nvim-tree/nvim-web-devicons", -- optional, but recommended
      },
      lazy = false, -- neo-tree will lazily load itself
      config = function ()
         vim.keymap.set('n','<leader>n',":Neotree filesystem reveal left<CR>")
         require('neo-tree').setup({
            window={
               width=25
            },
            sources = {
               "filesystem",
               "buffers",
               "git_status",
            },
            filesystem={
               default_sort = "sort_by_extension"
            }
         })
         
      end
   },
}
