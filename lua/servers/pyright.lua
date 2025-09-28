-- [ Pytohn Lsp Config ]
return function(capabilities, on_attach)
	vim.lsp.config("pyright", {
		on_attach = on_attach,
		capabilities = capabilities,
		settings = {
			pyright = {
				disableOrganizeImports = false,
				analysis = {
					autoSearchPaths = true,
					diagnosticMode = "workspace",
					useLibraryCodeForTypes = true,
					autoImportCompletion = true,
				},
			},
		},
	})
	vim.lsp.enable("pyright")
end
