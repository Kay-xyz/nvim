-- ============================================================================
-- minimal — 移植自 Zed 主题「Minimal」(author: tdfirth) 的 Dark 套
-- 源文件：minimal.json → themes[name=Dark].style
-- 用法：:colorscheme minimal
--
-- 说明：Zed 里大量颜色带 alpha（如 border "#FFFFFF09"、background "#FFFFFF09"），
-- Neovim 的 highlight 不支持 alpha，所以统一替换成最接近的实色，
-- 具体对应关系写在各条注释里。
-- ============================================================================

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "minimal"

local c = {
	bg = "#3b3b3b", -- Zed 原值 #222222 太暗，沿用之前的背景灰
	bg_float = "#494949", -- 浮动窗 / 当前行 / 选区（沿用之前的 CursorLine 色）
	bg_hl = "#545454", -- 选中元素（PmenuSel / TabLineSel），比 bg_float 再亮一档
	border = "#494949", -- 窗口分隔线
	accent = "#2188ff", -- border.focused
	fg = "#EEEEEE", -- text / editor.foreground
	fg_muted = "#B4B4B4", -- text.muted / string / number
	fg_dim = "#7B7B7B", -- comment / editor.line_number
	red = "#E5484D", -- error / deleted
	yellow = "#FFC53D", -- warning
	green = "#30A46C", -- created
	blue = "#0090FF", -- modified
	orange = "#e36209", -- conflict
	hint = "#969696", -- hint
	search = "#606060", -- search.match_background
}

local function hl(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- ---------------------------------------------------------------- 基础 UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_float })
hl("FloatBorder", { fg = c.border, bg = c.bg_float })
hl("FloatTitle", { fg = c.fg, bg = c.bg_float, bold = true })
hl("FloatFooter", { fg = c.fg_dim, bg = c.bg_float })

hl("Cursor", { fg = c.bg, bg = c.fg })
hl("lCursor", { link = "Cursor" })
hl("CursorIM", { link = "Cursor" })

-- 当前行 / 列
hl("CursorLine", { bg = c.bg_float })
hl("CursorColumn", { bg = c.bg_float })
hl("CursorLineNr", { fg = c.fg, bg = c.bg_float })
hl("CursorLineSign", { bg = c.bg_float })
hl("CursorLineFold", { bg = c.bg_float })

-- 行号 / 边栏
hl("LineNr", { fg = c.fg_dim, bg = c.bg })
hl("SignColumn", { fg = c.fg_dim, bg = c.bg })
hl("FoldColumn", { fg = c.fg_dim, bg = c.bg })
hl("Folded", { fg = c.fg_muted, bg = c.bg_hl })
hl("ColorColumn", { bg = c.bg_float })
hl("EndOfBuffer", { fg = c.bg, bg = c.bg })

-- 选择 / 搜索
hl("Visual", { bg = c.bg_float })
hl("VisualNOS", { bg = c.bg_float })
hl("Search", { bg = c.search })
hl("IncSearch", { fg = c.bg, bg = c.yellow, bold = true })
hl("CurSearch", { link = "IncSearch" })
hl("Substitute", { fg = c.bg, bg = c.red })
hl("MatchParen", { fg = c.accent, underline = true, bold = true })

-- 弹出菜单 / 补全
hl("Pmenu", { fg = c.fg, bg = c.bg_float })
hl("PmenuSel", { fg = c.fg, bg = c.bg_hl, bold = true })
hl("PmenuKind", { fg = c.fg_muted, bg = c.bg_float })
hl("PmenuKindSel", { fg = c.fg, bg = c.bg_hl })
hl("PmenuExtra", { fg = c.fg_dim, bg = c.bg_float })
hl("PmenuExtraSel", { fg = c.fg_muted, bg = c.bg_hl })
hl("PmenuSbar", { bg = c.bg_float })
hl("PmenuThumb", { bg = c.bg_hl })
hl("PmenuMatch", { fg = c.accent, bg = c.bg_float, bold = true })
hl("PmenuMatchSel", { fg = c.accent, bg = c.bg_hl, bold = true })

-- 状态栏 / 窗口分隔 / 标签页
hl("StatusLine", { fg = c.fg_muted, bg = c.bg })
hl("StatusLineNC", { fg = c.fg_dim, bg = c.bg })
hl("WinBar", { fg = c.fg_muted, bg = c.bg, bold = true })
hl("WinBarNC", { fg = c.fg_dim, bg = c.bg })
hl("WinSeparator", { fg = c.border })
hl("VertSplit", { link = "WinSeparator" })

hl("TabLine", { fg = c.fg_dim, bg = c.bg })
hl("TabLineSel", { fg = c.fg, bg = c.bg_hl, bold = true })
hl("TabLineFill", { bg = c.bg })

-- 命令行 / 消息
hl("MsgArea", { fg = c.fg_muted, bg = c.bg })
hl("MsgSeparator", { fg = c.border, bg = c.bg })
hl("ModeMsg", { fg = c.fg, bold = true })
hl("MoreMsg", { fg = c.green, bold = true })
hl("Question", { fg = c.blue })
hl("ErrorMsg", { fg = c.red, bold = true })
hl("WarningMsg", { fg = c.yellow })
hl("Error", { fg = c.red })

-- 其他 UI
hl("Directory", { fg = c.fg })
hl("Title", { fg = c.fg, bold = true })
hl("NonText", { fg = c.fg_dim })
hl("SpecialKey", { fg = c.fg_dim })
hl("Whitespace", { fg = c.bg_hl })
hl("Conceal", { fg = c.fg_dim })
hl("QuickFixLine", { bg = c.bg_float, bold = true })
hl("WildMenu", { fg = c.fg, bg = c.bg_hl })
hl("Added", { fg = c.green })
hl("Changed", { fg = c.blue })
hl("Removed", { fg = c.red })

-- 差异
hl("DiffAdd", { fg = c.green, bg = c.bg })
hl("DiffChange", { fg = c.yellow, bg = c.bg })
hl("DiffDelete", { fg = c.red, bg = c.bg })
hl("DiffText", { fg = c.bg, bg = c.blue, bold = true })

-- ---------------------------------------------------------------- 语法
hl("Comment", { fg = c.fg_dim })
hl("Constant", { fg = c.fg, bold = true })
hl("String", { fg = c.fg_muted })
hl("Character", { link = "String" })
hl("Number", { fg = c.fg_muted })
hl("Float", { link = "Number" })
hl("Boolean", { fg = c.fg, bold = true })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.fg, bold = true })
hl("Statement", { fg = c.fg })
hl("Keyword", { link = "Statement" })
hl("Conditional", { link = "Statement" })
hl("Repeat", { link = "Statement" })
hl("Label", { fg = c.fg })
hl("Operator", { fg = c.fg, bold = true })
hl("PreProc", { fg = c.fg, bold = true })
hl("Include", { link = "PreProc" })
hl("Define", { link = "PreProc" })
hl("Macro", { link = "PreProc" })
hl("PreCondit", { link = "PreProc" })
hl("Type", { fg = c.fg, bold = true })
hl("StorageClass", { link = "Type" })
hl("Structure", { link = "Type" })
hl("Typedef", { link = "Type" })
hl("Special", { fg = c.fg_muted })
hl("SpecialChar", { link = "Special" })
hl("Tag", { fg = c.fg })
hl("Delimiter", { fg = c.fg })
hl("SpecialComment", { fg = c.fg_dim })
hl("Debug", { fg = c.orange })
hl("Underlined", { underline = true })
hl("Ignore", { fg = c.fg_dim })
hl("Todo", { fg = c.yellow, bold = true })
hl("Italic", { italic = true })
hl("Bold", { bold = true })

-- ---------------------------------------------------------------- 诊断
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.hint })
hl("DiagnosticOk", { fg = c.green })

hl("DiagnosticSignError", { fg = c.red, bg = c.bg })
hl("DiagnosticSignWarn", { fg = c.yellow, bg = c.bg })
hl("DiagnosticSignInfo", { fg = c.blue, bg = c.bg })
hl("DiagnosticSignHint", { fg = c.hint, bg = c.bg })
hl("DiagnosticSignOk", { fg = c.green, bg = c.bg })

hl("DiagnosticVirtualTextError", { fg = c.red, bg = c.bg })
hl("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = c.bg })
hl("DiagnosticVirtualTextInfo", { fg = c.blue, bg = c.bg })
hl("DiagnosticVirtualTextHint", { fg = c.hint, bg = c.bg })
hl("DiagnosticVirtualTextOk", { fg = c.green, bg = c.bg })

hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.blue })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint })
hl("DiagnosticUnderlineOk", { undercurl = true, sp = c.green })

hl("DiagnosticFloatingError", { fg = c.red, bg = c.bg_float })
hl("DiagnosticFloatingWarn", { fg = c.yellow, bg = c.bg_float })
hl("DiagnosticFloatingInfo", { fg = c.blue, bg = c.bg_float })
hl("DiagnosticFloatingHint", { fg = c.hint, bg = c.bg_float })
hl("DiagnosticFloatingOk", { fg = c.green, bg = c.bg_float })

hl("DiagnosticDeprecated", { strikethrough = true, sp = c.red })
hl("DiagnosticUnnecessary", { fg = c.fg_dim })

-- LSP 引用高亮
hl("LspReferenceText", { bg = c.bg_hl })
hl("LspReferenceRead", { bg = c.bg_hl })
hl("LspReferenceWrite", { bg = c.bg_hl, underline = true })
hl("LspInlayHint", { fg = c.fg_dim, bg = c.bg_float, italic = true })

-- Git 符号（gitsigns 等插件）
hl("GitSignsAdd", { fg = c.green, bg = c.bg })
hl("GitSignsChange", { fg = c.blue, bg = c.bg })
hl("GitSignsDelete", { fg = c.red, bg = c.bg })
