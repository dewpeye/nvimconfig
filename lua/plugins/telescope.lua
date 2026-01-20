return{
   {
      'nvim-telescope/telescope.nvim', tag = 'v0.2.1',
      dependencies = {
         'nvim-lua/plenary.nvim',
         'andrew-george/telescope-themes',
         -- optional but recommended
         { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
      },
      config = function ()
         local telescope = require('telescope')
         telescope.load_extension('themes')
      end
   },
   {
         "nvim-telescope/telescope-ui-select.nvim",
         config = function ()
            require("telescope").setup {
               extensions = {
                  ["ui-select"] = {
                     require("telescope.themes").get_dropdown {
                        -- even more opts
                     }}}}
                     require("telescope").load_extension("ui-select")
                  end
   },
   vim.keymap.set('n', '<leader>fg', ":Telescope live_grep<CR>", { desc = 'Telescope live grep' }),
   vim.keymap.set('n', '<leader>ff', ":Telescope find_files<CR>", { desc = 'Telescope live grep' }),
   vim.keymap.set('n', '<leader>fb', ":Telescope buffers<CR>", { desc = 'Telescope buffers' }),
   vim.keymap.set('n', '<leader>fh', ":Telescope help_tags<CR>", { desc = 'Telescope help tags' }),
   vim.keymap.set("n", "<leader>th", ":Telescope themes<CR>", {noremap = true, silent = true, desc = "Theme Switcher"}),
}

