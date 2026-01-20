return{
   {
      "neovim/nvim-lspconfig",
      dependencies={
         "saghen/blink.cmp"
      },
      config = function()
         --capabilities
         local capabilities = vim.lsp.protocol.make_client_capabilities()
         vim.lsp.config('*',{capabilities=capabilities})
         vim.lsp.config['lua_ls'] = {
            cmd = { 'lua-language-server' },
            filetypes = { 'lua' },
            root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
            settings = {
               Lua = {
                  runtime = {
                     version = 'LuaJIT',
                  }
               }
            }
         }
         vim.diagnostic.config({
            virtual_lines = {
               current_line = true,
            },
         })
         end
   }
}
