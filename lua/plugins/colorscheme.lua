-- 主题：Minimal（移植自 Zed 主题「Minimal」的 Dark 套）
-- 配色定义在 ~/.config/nvim/colors/minimal.lua
-- 加载顺序放在 options 之后、其它插件之前，让插件能读到主题色
vim.o.termguicolors = true
vim.o.background = "dark"

vim.cmd.colorscheme("minimal")
