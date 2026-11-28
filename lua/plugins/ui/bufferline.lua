return {
    'akinsho/bufferline.nvim',
    event = vim.g.open_file_evt,
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
        -- Keymaps
        for i = 1, 9 do
            -- <leader>(number) to change buffer to that number
            vim.keymap.set("n", "<leader>" .. i, ":BufferLineGoToBuffer " .. i .. "<CR>",
                { desc = "which_key_ignore", noremap = true, silent = true })
        end
        vim.keymap.set("n", "<leader>/", ":BufferLinePickClose<cr>",
            { desc = "Bufferline: Pick Close", noremap = true, silent = true })
        vim.keymap.set("n", "<leader>bh", ":BufferLineMovePrev<cr>",
            { desc = "Bufferline: Move To Prev", noremap = true, silent = true })
        vim.keymap.set("n", "<leader>bl", ":BufferLineMoveNext<cr>",
            { desc = "Bufferline: Move To Next", noremap = true, silent = true })
        vim.keymap.set("n", "<leader>bp", ":BufferLineTogglePin<cr>",
            { desc = "Bufferline: Toggle Pin", noremap = true, silent = true })
        vim.keymap.set("n", "<leader>bc", ":BufferLinePickClose<cr>",
            { desc = "Bufferline: Pick Close", noremap = true, silent = true })

        vim.api.nvim_set_hl(0, "BufferLineSeparator", { fg = "#808080" })
        vim.opt.showtabline = 2

        local bufferline = require('bufferline')
        bufferline.setup({
            options = {
                numbers = function(opts)
                    return string.format('%s', opts.raise(opts.ordinal))
                end,
                show_buffer_close_icons = false,
                style_preset = {
                    bufferline.style_preset.no_italic
                },
                separator_style = "thin",
                indicator = {
                    style = 'underline'
                },
            },
        })
    end,
}
