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
         --:h lspconfig-all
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
         vim.lsp.config['basedpyright'] = {
            cmd={ "basedpyright-langserver", "--stdio" },
            filetypes = { "python" },
            -- on_attach (use "gF" to view): ../lsp/basedpyright.lua:25
            root_markers={ "pyrightconfig.json", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", ".git" },
            settings ={
               basedpyright = {
                  analysis = {
                     autoSearchPaths = true,
                     diagnosticMode = "openFilesOnly",
                     useLibraryCodeForTypes = true
                  }
               }
            }
         }
         vim.lsp.config["clangd"]={
            capabilities = {
               offsetEncoding = {"utf-8","utf-16"},
               textDocument = {
                  completion = {
                     editNearCursor = true
                  }
               }
            },
            cmd={"clangd"},
            filetypes = {"c","cpp","objc","objcpp","cuda"},
            root_markers={".clangd",".clang-tidy",".clang-format", "compile_commands.json", "compile_flags.txt", "configure.ac", ".git"}
         }
         --enable the lsps
         vim.lsp.enable({'lua_ls','basedpyright'})
      end
   }
}
