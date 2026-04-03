-- 调用命令
-- vim.cmd("vim command")
--
-- 创建命令
-- vim.api.nvim_create_user_command("MyCommand", function() end, { desc = "My Command" })

-- 选项框
-- local items = { "选项A", "选项B", "选项C" }
-- vim.ui.select(items, { 
    -- prompt = "请选择:",
    -- format_item = function(item)
        -- return "执行->" .. item
    -- end
-- }, function(choice)
    -- if choice == "选项A" then
        -- print("选了A")
    -- elseif choice == "选项B" then
        -- print("选了B")
    -- elseif choice == "选项C" then
        -- print("选了C")
    -- else
        -- print("取消")
    -- end
-- end)
--
-- 二选一
-- local choice = vim.fn.confirm("是否选择:", "&Yes\n&No\n&Cancel", 1)

local function choise_test()
    local items = { "选项A", "选项B", "选项C" }
    vim.ui.select(items, { 
        prompt = "请选择:",
        format_item = function(item)
            return "执行->" .. item
        end
    }, function(choice)
        if choice == "选项A" then
            print("选了A")
        elseif choice == "选项B" then
            print("选了B")
        elseif choice == "选项C" then
            print("选了C")
        else
            print("取消")
        end
    end)
end
vim.api.nvim_create_user_command("Choise", choise_test, { desc = "My Command" })
