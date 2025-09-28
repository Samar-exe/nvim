return function(capabilities, on_attach)
	vim.lsp.config("bashls", {
		on_attach = on_attach,
		capabilities = capabilities,
		filetypes = { "sh", "bash", "zsh" },
	})
	vim.lsp.enable("bashls")
end
