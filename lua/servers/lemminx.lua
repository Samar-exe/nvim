return function(capabilities, on_attach)
	vim.lsp.config("lemminx", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "xml" },
	})
	vim.lsp.enable("lemminx")
end
