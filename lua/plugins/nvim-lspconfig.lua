--==================================================================================================================
-- TITLE: nvim-lsp
-- LINK: https://github.com/neovim/nvim-lspconfig
-- DESC: Quickstart configs for Nvim LSP
--==================================================================================================================
return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"creativenull/efmls-configs-nvim",
		"hrsh7th/cmp-nvim-lsp",
	},
	config = function()
		require("utils.diagnostics").setup()
		require("servers")
	end,
}
