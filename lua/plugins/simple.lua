return {
    {
        "folke/tokyonight.nvim",        
        config = function()
            vim.cmd[[colorscheme tokyonight-night]]
            vim.api.nvim_set_hl(0,"Normal",{bg="none"})
        end,
    },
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
    }
}
