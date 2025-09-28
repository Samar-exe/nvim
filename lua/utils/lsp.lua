local M = {}

M.on_attach = function(client, bufnr)
	local keymap = vim.keymap.set
	local opts = {
		noremap = true,
		silent = true,
		buffer = bufnr,
	}

	-- Helper to add desc easily
	local function map(mode, lhs, rhs, desc)
		keymap(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
	end

	-- [ Native Neovim LSP Keymaps ]
	map("n", "gD", "<cmd>lua vim.lsp.buf.definition()<CR>", "LSP: Go to definition")
	map("n", "gS", "<cmd>vsplit | lua vim.lsp.buf.definition()<CR>", "LSP: Go to definition (vsplit)")
	map("n", "gra", "<cmd>lua vim.lsp.buf.code_action()<CR>", "LSP: Code actions")
	map("n", "grn", "<cmd>lua vim.lsp.buf.rename()<CR>", "LSP: Rename symbol")
	map("n", "<leader>D", "<cmd>lua vim.diagnostic.open_float({scope = 'line'})<CR>", "LSP: Line diagnostics")
	map("n", "[[", "<cmd>lua vim.diagnostic.goto_prev()<CR>", "LSP: Previous diagnostic")
	map("n", "]]", "<cmd>lua vim.diagnostic.goto_next()<CR>", "LSP: Next diagnostic")
	map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", "LSP: Hover documentation")

	-- [ FzfLua Keymaps ]
	map("n", "<leader>gd", "<cmd>FzfLua lsp_finder<CR>", "FzfLua: Find definition & references")
	map("n", "<leader>gr", "<cmd>FzfLua lsp_references<CR>", "FzfLua: List references")
	map("n", "<leader>gt", "<cmd>FzfLua lsp_typedefs<CR>", "FzfLua: Go to type definition")
	map("n", "<leader>gsd", "<cmd>FzfLua lsp_document_symbols<CR>", "FzfLua: Document symbols")
	map("n", "<leader>gsw", "<cmd>FzfLua lsp_workspace_symbols<CR>", "FzfLua: Workspace symbols")
	map("n", "<leader>gi", "<cmd>FzfLua lsp_implementations<CR>", "FzfLua: Go to implementations")

	-- [ DAP Keymaps (for jdtls) ]
	if client.name == "jdtls" then
		local dap = require("dap")
		map("n", "<leader>dc", dap.continue, "DAP: Continue/Start")
		map("n", "<leader>do", dap.step_over, "DAP: Step over")
		map("n", "<leader>di", dap.step_into, "DAP: Step into")
		map("n", "<leader>du", dap.step_out, "DAP: Step out")
		map("n", "<leader>db", dap.toggle_breakpoint, "DAP: Toggle breakpoint")
		map("n", "<leader>dr", dap.repl.open, "DAP: Open REPL")
	end

	-- [ Organize Imports ]
	if client.supports_method("textDocument/codeAction") then
		keymap("n", "<leader>oi", function()
			vim.lsp.buf.code_action({
				context = {
					only = { "source.organizeImports" },
					diagnostics = {},
				},
				apply = true,
				bufnr = bufnr,
			})
			vim.defer_fn(function()
				vim.lsp.buf.format({ bufnr = bufnr })
			end, 50)
		end, vim.tbl_extend("force", opts, { desc = "LSP: Organize imports + format" }))
	end
end

return M
