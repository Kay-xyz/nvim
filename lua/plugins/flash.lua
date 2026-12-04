-- flash.nvim：快速跳转
vim.pack.add({
    "https://github.com/folke/flash.nvim",
})

local flash = require("flash")

-- 跳转标签顺序：越靠前的字符给越近的匹配
-- 家行指法（左右手交替）→ 上行 → 下行，共 26 个字母
local labels = "fjdkslaghtyrueiwoqpbnvmcxz"

flash.setup({
    labels = labels,
    modes = {
        char = {
            enabled = true, -- 增强 f/t/F/T 动作
            jump_labels = true,
        },
        -- treesitter 选择（S）用同一套顺序，保持手感一致
        treesitter = {
            labels = labels,
        },
    },
})

-- 完整按键映射（参考 flash.nvim 默认配置）
vim.keymap.set({ "n", "x", "o" }, "s", function() flash.jump() end, { desc = "Flash" })
vim.keymap.set({ "n", "x", "o" }, "S", function() flash.treesitter() end, { desc = "Flash Treesitter" })
-- vim.keymap.set("o", "r", function() flash.remote() end, { desc = "Remote Flash" })
-- vim.keymap.set({ "o", "x" }, "R", function() flash.treesitter_search() end, { desc = "Treesitter Search" })
-- vim.keymap.set("c", "<c-s>", function() flash.toggle() end, { desc = "Toggle Flash Search" })
