return {
    -- Making bracket easier in visual mode
    {
        "kylechui/nvim-surround",
        version = "^3.0.0",
        event = vim.g.open_file_evt,
        config = true,
    },
    -- Automatically entering pair of the bracket symbol
    {
        'altermo/ultimate-autopair.nvim',
        event = { 'InsertEnter', 'CmdlineEnter' },
        branch = 'v0.6',
        opts = {},
    }
}
