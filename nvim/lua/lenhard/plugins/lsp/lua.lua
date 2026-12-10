vim.lsp.config('emmylua_ls', {
    cmd = { "emmylua_ls" },
    filetypes = { "lua" },
    root_markers = {
        { ".emmyrc.json", ".emmyrc.lua", ".luarc.json", ".luarc.jsonc" },
        { ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
        { ".git" }
    },
    on_init = function (client)
        -- If the workspace has its own emmylua_ls/lua_ls config file, defer to it.
        if client.workspace_folders then
            local path = client.workspace_folders[1].name
            if path ~= vim.fn.stdpath('config')
                and (vim.uv.fs_stat(path .. '/.emmyrc.json')
                    or vim.uv.fs_stat(path .. '/.luarc.json')) then
                client.config.settings = {}
            end
        end
    end,
    settings = {
        emmylua = {
            runtime = { version = 'LuaJIT' },
            diagnostics = { globals = { 'vim', 'hl' } },
            workspace = {
                library = {
                    vim.env.VIMRUNTIME,
                    "/usr/share/hypr/stubs"
                }
            },
            codelens = { enable = true },
            hint = { enable = true }
        }
    },
    workspace_required = false
})
vim.lsp.enable("emmylua_ls")
