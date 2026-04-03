return {
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = {"nvim-tree/nvim-web-devicons", "famiu/bufdelete.nvim"},
        config = function()
            require("bufferline").setup {
                options = {
                    mode = "buffer",
                    numbers = "ordinal",
                    offsets = {{
                        filetype = "NvimTree",
                        text = "File Explorer",
                        highlight = "Directory",
                        text_align = "left"
                    }}
                }
            }
            local opts = {
                noremap = true,      -- non-recursive
                silent = true,       -- do not show message
            }
            vim.keymap.set("n", "<leader>w", ":Bdelete<CR>", {desc = "Close Buffer"})

            vim.keymap.set("n", "<A-u>", ":BufferLineCyclePrev<CR>", opts)
            vim.keymap.set("n", "<A-o>", ":BufferLineCycleNext<CR>", opts)
            vim.keymap.set("n", "<A-w>", ":Bdelete<CR>", opts)
            vim.keymap.set("n", "<A-d>", ":Bwipeout<CR>", opts)
            for i = 1, 9 do
                vim.keymap.set("n", "<leader>" .. i, function()
                    require("bufferline").go_to(i, true)
                end)
            end
        end
    }
}
