-- LSP：定义跳转 / hover / 诊断
-- 服务器配置交给 nvim-lspconfig：它本质是一堆 <rtp>/lsp/*.lua 默认配置，
-- 本机 nvim 的 runtime 没带 lsp/ 目录，所以用插件补上（省去每种语言手写 cmd/root_markers）
vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

-- lua_ls：把 nvim 运行时加进 workspace.library，这样 vim.api.* 之类也能 gd / hover
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = { library = { vim.env.VIMRUNTIME } },
			diagnostics = { globals = { "vim" } },
		},
	},
})

-- 只启用系统里装了的服务器（gopls / lua-language-server / jails）
local servers = { "lua_ls", "gopls" }

-- jai：Jails（https://github.com/SogoCZE/Jails），LSP 走 stdio，需要 jai 编译器在 PATH 里
-- nvim 没内置 *.jai 的文件类型，这里手动登记，否则服务器永远触发不了
if vim.fn.executable("jails") == 1 then
	vim.filetype.add({ extension = { jai = "jai" } })
	vim.lsp.config("jai", {
		cmd = { "jails" },
		filetypes = { "jai" },
		-- 项目里有 jails.json 就优先用它（里面可以指定 roots / local_modules / build_root），
		-- 没 jails.json / 不是 git 仓库时，退到 Jai 项目的典型入口文件上
		root_markers = { "jails.json", ".git", "build.jai", "main.jai" },
	})
	table.insert(servers, "jai")
end

vim.lsp.enable(servers)

-- 诊断：行尾虚拟文本 + 下划线，主题里已有 Diagnostic* 配色
-- signs 关掉：没开行号列，signs 会在左侧临时多出一列，导致整行文本左右横移
-- （想要左侧图标就把 signs 改成 true）
vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 4, source = false },
	signs = false,
	update_in_insert = false,
})

-- 跳转：只有一个结果直接跳，多个结果交给 telescope 选
local function goto_location(method, picker)
	local win = vim.api.nvim_get_current_win()
	local bufnr = vim.api.nvim_win_get_buf(win)
	local params = vim.lsp.util.make_position_params(win, "utf-16")

	vim.lsp.buf_request_all(bufnr, method, params, function(results)
		local locations = {}
		for _, response in pairs(results or {}) do
			if response.result then
				vim.list_extend(locations, response.result)
			end
		end

		if #locations == 1 then
			vim.lsp.util.show_document(locations[1], "utf-16", { reuse_win = true, focus = true })
		elseif #locations > 1 then
			vim.schedule(picker)
		else
			vim.notify("未找到定义", vim.log.levels.INFO)
		end
	end)
end

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
		end
		local builtin = require("telescope.builtin")

		map("gd", function()
			goto_location("textDocument/definition", builtin.lsp_definitions)
		end, "跳转到定义")
		map("gD", function()
			goto_location("textDocument/declaration", builtin.lsp_declarations)
		end, "跳转到声明")
		-- 全局 K 被占成翻页了，hover 放到 gK
		map("gK", vim.lsp.buf.hover, "查看文档")
	end,
})

-- 诊断间跳转（全局，不依赖具体文件类型）
vim.keymap.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, { desc = "下一个诊断" })
vim.keymap.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, { desc = "上一个诊断" })
