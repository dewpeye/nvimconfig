function Tele_transparency()
   local color = "none"
   vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
   vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})

   vim.api.nvim_set_hl(0, 'TelescopeNormal', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopeBorder', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePromptTitle', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePromptBorder', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePreviewTitle', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopeResultsTitle', {bg=color})   
end
return{
   {
     "folke/tokyonight.nvim",
     opts = {
        transparent = true,
        styles = {
           floats = "dark",
           sidebars = "dark",
        },
     },
     config = function()
         vim.cmd.colorscheme "tokyonight-night"
      end,
   },
   {
      "xiyaowong/transparent.nvim",
      config =function ()
         require("tokyonight").setup{ transparent = vim.g.transparent_enabled }
         require("transparent").setup({
            extra_groups = {
               "Telescope"
            }
         })
         require('transparent').clear_prefix('NeoTree')
         Tele_transparency()
      end
   }
}
