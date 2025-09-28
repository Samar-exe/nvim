return function(capabilities, on_attach)
	local selene = require("efmls-configs.linters.selene")
	local stylua = require("efmls-configs.formatters.stylua")

	local flake8 = require("efmls-configs.linters.flake8")
	local black = require("efmls-configs.formatters.black")

	local eslint_d = require("efmls-configs.linters.eslint_d")
	local prettier = require("efmls-configs.formatters.prettier")

	local fixjson = require("efmls-configs.formatters.fixjson")

	local shellcheck = require("efmls-configs.linters.shellcheck")
	local shfmt = require("efmls-configs.formatters.shfmt")

	local cpplint = require("efmls-configs.linters.cpplint")
	local clang_format = require("efmls-configs.formatters.clang_format")

	local google_java_format = require("efmls-configs.formatters.google_java_format")

	vim.lsp.config("efm", {
		on_attach = on_attach,
		capabilities = capabilities,
		filetype = {
			"c",
			"cpp",
			"css",
			"html",
			"java",
			"javascript",
			"javascriptreact",
			"json",
			"jsonc",
			"lua",
			"markdown",
			"python",
			"sh",
			"typescript",
			"typescriptreact",
		},
		init_options = {
			documentFormatting = true,
			documentRangeFormatting = true,
			hover = true,
			documentSymbol = true,
			codeAction = true,
			completion = true,
		},
		settings = {
			languages = {
				c = { cpplint, clang_format },
				cpp = { cpplint, clang_format },
				css = { prettier },
				html = { prettier },
				java = { google_java_format },
				javascript = { eslint_d, prettier },
				javascriptreact = { eslint_d, prettier },
				json = { fixjson, eslint_d },
				jsonc = { fixjson, eslint_d },
				lua = { selene, stylua },
				markdown = { prettier },
				python = { flake8, black },
				sh = { shellcheck, shfmt },
				typescript = { eslint_d, prettier },
				typescriptreact = { eslint_d, prettier },
			},
		},
	})
	vim.lsp.enable("efm")
end
