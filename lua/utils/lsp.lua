local M = {}
M.on_attach = function(client, bufnr)
	local map = vim.keymap.set
	local opts = {
		noremap = true, -- prevent non-recursive mapping
		silent = true, -- don't print the command to the cli
		buffer = bufnr, -- restrict keymap to local buffer number
	}

	-- [ Native neovim keymaps ]
	map("n", "<leader>gD", "<cmd>lua vim.lsp.buf.definition()<CR>", opts) -- go to definition
	map("n", "<leader>gS", "<cmd>vsplit | lua vim.lsp.buf.definition()<CR>", opts) -- go to definition but in split
	map("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts) -- Code actions
	map("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", opts) -- Rename symbol
	map("n", "<leader>D", "<cmd>lua vim.diagnostic.open_float({scope = 'line'})<CR>", opts) -- Line Diagnostics
	map("n", "<leader>d", "<cmd>lua vim.diagnostic.open_float()<CR>", opts) -- Cursor Diagnostics
	map("n", "<leader>pd", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts) -- previous diagnostics
	map("n", "<leader>pn", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts) -- next diagnostics
	map("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", opts) -- hover documentation

	-- [ Fzf lua keymaps ]
	map("n", "<leader>gd", "<cmd>FzfLua lsp_finder<CR>", opts) -- LSP finder (definition + reference)
	map("n", "<leader>gr", "<cmd>FzfLua lsp_references<CR>", opts) -- Show all references of a symbol
	map("n", "<leader>gt", "<cmd>FzfLua lsp_typedefs<CR>", opts) -- Jump to to type definition
	map("n", "<leader>ds", "<cmd>FzfLua lsp_document_symbols<CR>", opts) -- List all symbols (document)
	map("n", "<leader>ws", "<cmd>FzfLua lsp_workspace_symbols<CR>", opts) -- List all symbols (workspce)
	map("n", "<leader>gi", "<cmd>FzfLua lsp_implementations<CR>", opts) -- Go to implementations

	-- [ DAP keymaps]
	if client.name == "" then
		local dap = require("dap")
		map("n", "<leader>dc", dap.continue, opts) -- Continue Start
		map("n", "<leader>do", dap.step_over, opts) -- Step over
		map("n", "<leader>di", dap.step_into, opts) -- Step into
		map("n", "<leader>du", dap.step_out, opts) -- Step out
		map("n", "<leader>db", dap.toggle_breakpoint, opts) -- Toggle breakpoint
		map("n", "<leader>dr", dap.repl.open, opts) -- Open DAP REPL
	end

	-- [ Order Imports ]
	if client.supports_method("textDocument/codeAction") then
		map("n", "<leader>oi", function()
			vim.lsp.buf.code_action({
				context = {
					only = { "source.organizeImports" },
					diagnostics = {},
				},
				apply = true,
				bufnr = bufnr,
			})
			--format after changing import order
			vim.defer_fn(function()
				vim.lsp.buf.format({ bufnr = bufnr })
			end, 50)
		end, opts)
	end
end

return M
