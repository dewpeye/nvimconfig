return{
   'saghen/blink.cmp',
   version = 'v1.8.0',
   dependencies = { 'rafamadriz/friendly-snippets' },

   opts = {
      keymap = { preset = 'default' },

      appearance = {
         -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
         -- Adjusts spa`gging to ensure icons are aligned
         nerd_font_variant = 'normal'
      },

      completion = { documentation = { auto_show = false } },

   },
}
