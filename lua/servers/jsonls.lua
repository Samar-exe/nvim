return function(capabilities, on_attach)
	vim.lsp.config("jsonls", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "json", "jsonc" },
	})
	vim.lsp.enable("jsonls")
end
