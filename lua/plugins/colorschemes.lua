function Tele_transparency()
   local color = "none"
   vim.api.nvim_set_hl(0, "FoatBorder", {bg = "NONE",fg = "NONE"})
   vim.api.nvim_set_hl(0, "NormalFloat", {bg = "NONE"})

   vim.api.nvim_set_hl(0, 'TelescopeNormal', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopeBorder', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePromptTitle', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePromptBorder', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopePreviewTitle', {bg=color})
   vim.api.nvim_set_hl(0, 'TelescopeResultsTitle', {bg=color})

end
return{
   {
      "catppuccin/nvim", name = "catppuccin", priority = 1000,
      config = function()
         require("catppuccin").setup({
            transparent_background = true,
            flavour = "mocha"
         })
         vim.cmd("colorscheme catppuccin-mocha")
      end
   },

   {
      "lukas-reineke/indent-blankline.nvim",
      main = "ibl",
      opts = {},
      config = function ()
         local highlight = {
            "RainbowRed",
            "RainbowYellow",
            "RainbowBlue",
            "RainbowOrange",
            "RainbowGreen",
            "RainbowViolet",
            "RainbowCyan",
         }

         local hooks = require "ibl.hooks"
         -- create the highlight groups in the highlight setup hook, so they are reset
         -- every time the colorscheme changes
         hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
            vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
            vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
            vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
            vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
            vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
            vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
            vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
         end)

         require("ibl").setup { indent = { highlight = highlight } }
      end
   },
   {
      "rebelot/kanagawa.nvim"
   }
}
