-- leader 键（空格）：所有 <leader> 前缀映射都依赖它，必须最先设置
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

opt.number = false -- 不显示行号列（行号只在右下角 ruler 里显示）
opt.cursorline = true
opt.clipboard = "unnamedplus"
opt.wrap = false
opt.expandtab = true -- 关键：将 Tab 键输入转换为空格
opt.tabstop = 4 -- 一个 Tab 字符显示为 4 个空格宽度
opt.softtabstop = 4 -- 编辑时按 Tab 键，插入 4 个空格
opt.shiftwidth = 4 -- 自动缩进（>> 或 <<）时移动 4 个空格
opt.confirm = true
opt.ignorecase = true
opt.smartcase = true

-- 隐藏缓冲区末尾（文件末尾之后）的 ~ 波浪号
-- 注意 eob 必须给一个字符（空格），设为空字符串不会生效
opt.fillchars:append({ eob = " " })

-- 不显示底部状态栏
-- laststatus=0：单窗口时完全隐藏；分屏时每个窗口仍有一条（它同时充当窗口分隔线，无法去掉）
opt.laststatus = 0
-- 分屏时那条状态栏内容置空，只留一条可配置的底色
opt.statusline = "%#Normal#"

-- ruler 只显示行号（%l），并推到屏幕最右
-- 注意：rulerformat 不像 statusline 那样默认右对齐，不写 %= 会从命令行最左侧开始输出
-- 所以用 %= 填充空白，把行号顶到最右（原来 All 的位置）
-- 不设的话默认是 "%l,%c" + All / Top / Bot / 百分比
vim.opt.rulerformat = "%=%l"

-- 自动清理空的无名缓冲区
local function close_empty_unnamed_buffers()
	for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
		if
			vim.api.nvim_buf_is_loaded(bufnr)
			and vim.api.nvim_buf_get_name(bufnr) == ""
			and vim.api.nvim_get_option_value("buftype", { buf = bufnr }) == ""
		then
			local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
			local is_empty = #lines == 1 and lines[1] == ""
			local windows = vim.fn.win_findbuf(bufnr)

			-- 确保它不在任何窗口中显示，且未被修改
			if is_empty and #windows == 0 and not vim.api.nvim_get_option_value("modified", { buf = bufnr }) then
				vim.api.nvim_buf_delete(bufnr, { force = true })
			end
		end
	end
end

-- 打开真实文件后触发清理
vim.api.nvim_create_autocmd("BufReadPost", {
	callback = close_empty_unnamed_buffers,
})
