return {
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        dependencies = {"nvim-tree/nvim-web-devicons"},
        config = function()
            require("nvim-tree").setup{}
            --local opts = {
                --noremap = true,      -- non-recursive
                --silent = true,       -- do not show message
            --}
            local is_open = false

            vim.keymap.set("n", "<leader>t", function()
                if is_open then
                    is_open = false
                    return ":NvimTreeClose<CR>"
                else
                    is_open = true
                    return ":NvimTreeOpen<CR>"
                end
            end, {expr = true})
        end
    }
}
