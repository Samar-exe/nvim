return function(capabilities, on_attach)
	vim.lsp.config("emmet_ls", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetype = {
			"typescript",
			"javascript",
			"typescriptreact",
			"javascriptreact",
			"css",
			"sass",
			"scss",
			"vue",
			"jsp",
		},
	})
end
