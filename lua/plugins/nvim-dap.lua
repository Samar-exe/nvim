return {
	"mfussenegger/nvim-dap",
	config = function()
		local dap = require("dap")

		-- DAP signs
		vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DapBreakpoint" })
		vim.fn.sign_define("DapBreakpointCondition", { text = "", texthl = "DapBreakpoint" })
		vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "DapBreakpoint" })
		vim.fn.sign_define("DapStopped", { text = "", texthl = "DapStopped" })

		-- General DAP keymaps (these will be available globally)
		local opts = { noremap = true, silent = true }
		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
		end

		map("n", "<leader>dc", dap.continue, "DAP: Continue/Start")
		map("n", "<leader>do", dap.step_over, "DAP: Step over")
		map("n", "<leader>di", dap.step_into, "DAP: Step into")
		map("n", "<leader>du", dap.step_out, "DAP: Step out")
		map("n", "<leader>db", dap.toggle_breakpoint, "DAP: Toggle breakpoint")
		map("n", "<leader>dB", function()
			dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
		end, "DAP: Set conditional breakpoint")
		map("n", "<leader>dr", dap.repl.open, "DAP: Open REPL")
		map("n", "<leader>dl", dap.run_last, "DAP: Run last")

		-- Note: Java DAP configuration is handled by nvim-jdtls automatically
		-- No need to manually configure dap.configurations.java here
	end,
}
