return {
    'nvim-telescope/telescope.nvim',
    branch = "master",
    dependencies = { 
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config =
        function ()
            local builtin = require('telescope.builtin')
            vim.keymap.set('n', '<leader>fg', builtin.find_files, { desc = "Find file" })
            -- prioritize excluding .gitignore files for performance and relevance
            vim.keymap.set('n', '<leader>ff', builtin.git_files, { desc = "Find in git files" })
            vim.keymap.set('n', '<leader>fs',
                function()
                    builtin.grep_string({ search = vim.fn.input("Grep > ") });
                end,
                { desc = "Find string" }
            )
            vim.keymap.set("n", "<leader>fw",
                function()
                    local word_under_cursor = vim.fn.expand("<cword>")
                    builtin.grep_string({search = word_under_cursor})
                end,
                { desc = "Find string under cursor in entire project" }
            )
            -- Grep text only inside git-modified files
            local function live_grep_git_changed_files()
              local handle = io.popen("git ls-files --modified --others --exclude-standard")
              local result = handle:read("*a")
              handle:close()
              
              local files = {}
              for file in string.gmatch(result, "[^\r\n]+") do
                table.insert(files, file)
              end
            
              if #files == 0 then
                print("No changed files found.")
                return
              end
            
              builtin.live_grep({
                search_dirs = files,
              })
            end
            vim.keymap.set("n", "<leader>fm", live_grep_git_changed_files, { desc = "Grep in git changed files" })
        end
}



