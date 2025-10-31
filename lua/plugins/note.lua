return {
	--	{ dir = "~/dev/open-source/neovim-plugins/note.nvim" },
	"samar-exe/nvim-notes",
	config = function()
		require("nvim-notes").setup({
			directories = {},
		})
		-- Todo management
		vim.keymap.set("n", "<leader>tt", "<cmd>lua require('notes').toggle_todo()<cr>", { desc = "Toggle todo" })
		vim.keymap.set("n", "<leader>ta", "<cmd>lua require('notes').add_todo()<cr>", { desc = "Add todo" })

		-- Note management
		vim.keymap.set("n", "<leader>nn", "<cmd>NotesNew<cr>", { desc = "New note" })
		vim.keymap.set("n", "<leader>no", "<cmd>NotesOpen<cr>", { desc = "Open note" })
		vim.keymap.set("n", "<leader>nf", "<cmd>NotesSearch<cr>", { desc = "Find in notes" })
		vim.keymap.set("n", "<leader>nd", "<cmd>NotesDaily<cr>", { desc = "Daily note" })
		vim.keymap.set("n", "<leader>nq", "<cmd>NotesQuick<cr>", { desc = "Quick note" })
		vim.keymap.set("n", "<leader>nb", "<cmd>NotesBrowse<cr>", { desc = "Browse notes" })
		vim.keymap.set("n", "<leader>nl", "<cmd>NotesList<cr>", { desc = "List notes" })
	end,
}
