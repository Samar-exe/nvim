local M = {}

local scheme_file = vim.fn.expand("~/.local/state/caelestia/scheme.json")

function M.load()
	local ok, json = pcall(vim.fn.readfile, scheme_file)
	if not ok then
		return
	end

	local decoded = vim.json.decode(table.concat(json, "\n"))
	if not decoded or not decoded.colors then
		return
	end

	-- Example: Map Caelestia colors to Neovim highlights
	local c = decoded.colors
	vim.api.nvim_set_hl(0, "Normal", { fg = c.foreground, bg = c.background })
	vim.api.nvim_set_hl(0, "Comment", { fg = c.comment, italic = true })
	vim.api.nvim_set_hl(0, "String", { fg = c.string })
	vim.api.nvim_set_hl(0, "Function", { fg = c.accent })
	-- Add more groups depending on Caelestia’s JSON
end

return M
