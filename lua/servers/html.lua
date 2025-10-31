return function(capabilities, on_attach)
	vim.lsp.config("html", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "html", "jsp" },
		embeddedLanguages = {
			css = true,
			javascript = true,
			java = true,
		},
		root_markers = { "*" },
	})
	vim.lsp.enable("html")
end
