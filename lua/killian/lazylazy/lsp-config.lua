-- ~/.config/nvim/lua/plugins/lspconfig.lua
-- mason is breaking; starting anew
return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        'WhoIsSethDaniel/mason-tool-installer.nvim',
        --"mfussenegger/nvim-jdtls",
        "hrsh7th/cmp-nvim-lsp",
        { 'j-hui/fidget.nvim', opts = {} },
        -- plugin for ruby YARD docs
        'noprompt/vim-yardoc',
    },

    config = function()
        local mason = require("mason")
        mason.setup()
        local mason_lspconfig = require("mason-lspconfig")
        local mason_tool_installer = require("mason-tool-installer")

        -- servers installed by mason (keys are lspconfig names)
        local server_configs = {
            -- place language server names and their configuration here as a key-value pair
            ts_ls = {},
            pyright = {},
            ruby_lsp = {},
        }

        local mason_ensure_installed = vim.tbl_keys(server_configs or {})
        vim.list_extend(
            mason_ensure_installed,
            {
                -- place other packages you want to install but not configure with mason here
                -- e.g. language servers not configured with nvim-lspconfig, linters, formatters, etc.
                "jdtls",
            }
        )
        mason_tool_installer.setup({
            ensure_installed = mason_ensure_installed
        })

        -- completion capabilities for every server
        vim.lsp.config("*", {
            capabilities = vim.tbl_deep_extend(
                "force",
                vim.lsp.protocol.make_client_capabilities(),
                require("cmp_nvim_lsp").default_capabilities()
            ),
        })
        for name, cfg in pairs(server_configs) do
            vim.lsp.config(name, cfg)
        end

        -- mason-lspconfig v2 auto-enables every mason-installed server
        -- (jdtls is started by ftplugin/java.lua instead)
        mason_lspconfig.setup({
            automatic_enable = { exclude = { "jdtls", "sorbet" } },
        })

        -- Sorbet: only in projects with sorbet/config (e.g. scriptdash), using the
        -- project's pinned sorbet via bundler. Runs alongside ruby_lsp, which
        -- detects Sorbet and defers typed-file features to it.
        vim.lsp.config("sorbet", {
            cmd = { "bundle", "exec", "srb", "tc", "--lsp" },
            root_dir = function(bufnr, on_dir)
                local root = vim.fs.root(bufnr, { "Gemfile" })
                if root and vim.uv.fs_stat(root .. "/sorbet/config") then
                    on_dir(root)
                end
            end,
        })
        vim.lsp.enable("sorbet")

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("lsp-attach-keybinds", { clear = true }),
            callback = function(e)
                local keymap = function(keys, func)
                    vim.keymap.set("n", keys, func, { buffer = e.buf })
                end
                local builtin = require("telescope.builtin")

                --Binds gd to jump to the definition of the symbol under the cursor using the LSP (Language Server Protocol).
                keymap("gd", builtin.lsp_definitions)
                --Binds gD to jump to the declaration of the symbol under the cursor using the LSP.
                keymap("gD", vim.lsp.buf.declaration)
                --Binds gr to show all references to the symbol under the cursor using the LSP.
                keymap("gr", builtin.lsp_references)
                --Binds gI to show the implementations of the symbol under the cursor (e.g., where interfaces or abstract methods are implemented).
                keymap("gI", builtin.lsp_implementations)
                --Binds <leader>D to jump to the type definition of the symbol under the cursor using the LSP.
                keymap("<leader>D", builtin.lsp_type_definitions)
                --Binds <leader>ds to show all symbols in the current document (functions, classes, etc.) using the LSP.
                keymap("<leader>ds", builtin.lsp_document_symbols)
                --Binds <leader>ws to search and show symbols across the entire workspace (project) dynamically using the LSP.
                keymap("<leader>ws", builtin.lsp_dynamic_workspace_symbols)
                --Binds <leader>rn to rename the symbol under the cursor using the LSP.
                keymap("<leader>rn", vim.lsp.buf.rename)
                --Binds <leader>ca to trigger code actions at the cursor's location (e.g., auto-fix, refactoring) using the LSP.
                keymap("<leader>ca", vim.lsp.buf.code_action)
                --Binds K to show hover information about the symbol under the cursor (e.g., documentation) using the LSP.
                keymap("K", vim.lsp.buf.hover)
                --show diagnostic errors
                keymap("<leader>e", function()
                    vim.diagnostic.open_float(nil, { focus = false })
                end)
            end
        })
    end
}
