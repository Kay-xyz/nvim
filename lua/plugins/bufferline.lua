-- bufferline：缓冲区标签栏
vim.pack.add({
	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
})

require("bufferline").setup({
	options = {
		indicator = {
			style = "none", -- 不显示左侧指示条/图标（原来 icon 模式会渲染一个紫色小方块）
		},
		separator_style = "thin", -- 分隔符样式，可选 "thin", "thick", "slant"
		show_buffer_icons = false,
		show_buffer_close_icons = false,
		show_close_icon = false,
		-- diagnostics = "nvim_lsp", -- 显示 LSP 诊断信息（错误/警告数量）
		offsets = { -- 与 neo-tree 的集成，避免顶栏被文件树遮挡
			{
				filetype = "neo-tree",
				-- 不设 text：offset 区仍按 neo-tree 窗口宽度留白，但不显示 "File Explorer" 标题
				-- （offset.lua 中 text 为 nil 时用空格填充，宽度由窗口宽度决定）
				-- 显式指定高亮组，背景与标签栏一致；不设的话会沿用它下方 neo-tree 窗口的 Normal 背景
				highlight = "BufferLineOffset",
				separator = true,
			},
		},
	},
})

-- ---------------------------------------------------------------------------
-- 配色：非选中标签 / 空白区域 #3b3b3b，选中标签 #494949
-- bufferline v3 起 options.highlights 已废弃，统一用 nvim_set_hl
-- 放在这里而不是单独的 colorscheme 配置文件：本文件在 setup() 之后执行，顺序有保证
-- ---------------------------------------------------------------------------
-- 颜色取自主题 Minimal Dark（colors/minimal.lua 里的 c 表）
local BG = "#3b3b3b" -- 标签栏底色（沿用之前的背景灰）
local SEL_BG = "#494949" -- 选中标签（沿用之前的选中色）
local FG = "#B4B4B4" -- text.muted
local FG_SEL = "#EEEEEE" -- text
local FG_MUTED = "#7B7B7B" -- editor.line_number / comment
local ACCENT = "#0090FF" -- modified
local RED = "#E5484D" -- error

local highlights = {
	BufferLineFill = { bg = BG },
	-- neo-tree 上方 offset 区的背景（与标签栏同色）
	BufferLineOffset = { bg = BG },
	BufferLineBackground = { fg = FG, bg = BG },

	-- 标签本体
	BufferLineBuffer = { fg = FG, bg = BG },
	BufferLineBufferVisible = { fg = FG_MUTED, bg = BG },
	BufferLineBufferSelected = { fg = FG_SEL, bg = SEL_BG, bold = true },

	-- 分隔符：fg 与所在底色一致才无缝
	BufferLineSeparator = { fg = BG, bg = BG },
	BufferLineSeparatorVisible = { fg = BG, bg = BG },
	BufferLineSeparatorSelected = { fg = SEL_BG, bg = SEL_BG },

	-- 当前标签左侧指示条（style = "none" 后不会渲染，颜色保留作双保险）
	BufferLineIndicatorSelected = { fg = SEL_BG, bg = SEL_BG },

	-- 关闭按钮
	BufferLineCloseButton = { fg = FG_MUTED, bg = BG },
	BufferLineCloseButtonVisible = { fg = FG_MUTED, bg = BG },
	BufferLineCloseButtonSelected = { fg = RED, bg = SEL_BG },

	-- 修改标记
	BufferLineModified = { fg = ACCENT, bg = BG },
	BufferLineModifiedVisible = { fg = ACCENT, bg = BG },
	BufferLineModifiedSelected = { fg = ACCENT, bg = SEL_BG },

	-- 序号
	BufferLineNumbers = { fg = FG_MUTED, bg = BG },
	BufferLineNumbersVisible = { fg = FG_MUTED, bg = BG },
	BufferLineNumbersSelected = { fg = FG_SEL, bg = SEL_BG },

	-- 与 neo-tree offset 区的分隔线
	BufferLineOffsetSeparator = { fg = BG, bg = BG },

	-- 诊断（setup 里 diagnostics 目前是注释状态，留着备用）
	BufferLineError = { fg = RED, bg = BG },
	BufferLineErrorSelected = { fg = RED, bg = SEL_BG },
}

local function apply_highlights()
	for name, attrs in pairs(highlights) do
		vim.api.nvim_set_hl(0, name, attrs)
	end
end

apply_highlights()

-- 切换主题后会被重设，挂上 autocmd 保证颜色不丢
vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_highlights })
