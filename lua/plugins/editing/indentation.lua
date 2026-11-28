return {
    -- Also detecting indent in blankline
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        opts = {
            scope = { enabled = false },
        },
        event = vim.g.open_file_evt
    },
    -- Automatically detect indent size
    {
        'Darazaki/indent-o-matic',
        event = vim.g.open_file_evt,
        opts = {}
    },
}
