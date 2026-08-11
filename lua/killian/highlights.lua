-- lua/highlights.lua
vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", { fg = "#FFD866", bold = true })
vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", { fg = "#FC9867", bold = true })
vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", { fg = "#AB9DF2" })
vim.api.nvim_set_hl(0, "@markup.list.unchecked",       { fg = "#A9DC76" })
vim.api.nvim_set_hl(0, "@markup.list.checked",         { fg = "#727072" })

-- ruby YARD links, via https://www.notion.so/alto/Documentation-Standards-a05f601beeff4d29ac0d71e90a44f3a0#268c864b5e4548148c9644683dd840b3
vim.cmd([[
    hi link yardType Type
    hi link yardTypeList Type
    hi link yardLiteral Type
    hi link yardParamName SpecialComment
    hi link yardParam String
    hi link yardOption String
    hi link yardReturn Macro
    hi link yardExample Title
    hi link yardGenericTag Tag
    hi link yardDeprecated Error
]])
