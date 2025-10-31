return {
	"OXY2DEV/markview.nvim",
	lazy = false,
	-- For `nvim-treesitter` users.
	priority = 49,
	config = function()
		-- PRESETS
		-- local presets = require('markview.presets').heading
		-- require('markview').setup {
		--   markdown = {
		--     headings = presets.slanted,
		--   },
		-- }
		require("markview").setup({
			experimental = {
				check_rtp = false,
			},
			markdown = {
				headings = {},
			},
		})
		require("markview.extras.checkboxes").setup()
		require("markview.extras.editor").setup()
	end,
}
