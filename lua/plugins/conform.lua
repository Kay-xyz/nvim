-- conform.nvim：代码格式化（format-on-save，统一管理）
vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
	formatters_by_ft = {
		-- 只保留 go：其余（stylua / rustfmt / zigfmt / shfmt）二进制都没装，
		-- 留着只会在保存时刷 "Formatters unavailable for xxx file"
		-- goimports = gofmt + 自动增删 import（缺失的补上、没用的删掉）
		go = { "goimports" },
	},
	format_on_save = {
		timeout_ms = 500,
		-- 没在上面配置 formatter 的文件类型，回退到 LSP 格式化
		lsp_format = "fallback",
	},
})
