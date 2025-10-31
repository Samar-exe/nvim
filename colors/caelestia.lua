-- ~/.config/nvim/colors/caelestia.lua
local path = vim.fn.expand("~/.local/state/caelestia/scheme.json")

local fd = io.open(path, "r")
if not fd then
	vim.notify("Caelestia scheme.json not found", vim.log.levels.WARN)
	return
end

local content = fd:read("*a")
fd:close()

local ok, scheme = pcall(vim.fn.json_decode, content)
if not ok then
	vim.notify("Failed to parse scheme.json", vim.log.levels.ERROR)
	return
end

local c = scheme.colours
vim.g.caelestia_transparent = vim.g.caelestia_transparent or false

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "caelestia"

local hl = vim.api.nvim_set_hl
local bg = vim.g.caelestia_transparent and "NONE" or "#" .. c.background
local surface = vim.g.caelestia_transparent and "NONE" or "#" .. c.surface0

-- ========================
-- Core UI
-- ========================
hl(0, "Normal", { fg = "#" .. c.text, bg = bg })
hl(0, "NormalFloat", { fg = "#" .. c.text, bg = surface })
hl(0, "FloatBorder", { fg = "#" .. c.outline, bg = surface })
hl(0, "CursorLine", { bg = "#" .. c.surface1 })
hl(0, "CursorLineNr", { fg = "#" .. c.primary, bold = true })
hl(0, "Visual", { bg = "#" .. c.surface2 })
hl(0, "Search", { fg = "#" .. c.onPrimary, bg = "#" .. c.primary })
hl(0, "IncSearch", { fg = "#" .. c.onPrimary, bg = "#" .. c.secondary })
hl(0, "Pmenu", { fg = "#" .. c.text, bg = surface })
hl(0, "PmenuSel", { fg = "#" .. c.onPrimary, bg = "#" .. c.primary })
hl(0, "PmenuSbar", { bg = "#" .. c.surface1 })
hl(0, "PmenuThumb", { bg = "#" .. c.surface2 })
hl(0, "StatusLine", { fg = "#" .. c.text, bg = surface })
hl(0, "StatusLineNC", { fg = "#" .. c.overlay1, bg = surface })
hl(0, "TabLine", { fg = "#" .. c.overlay1, bg = surface })
hl(0, "TabLineSel", { fg = "#" .. c.onPrimary, bg = "#" .. c.primary })
hl(0, "TabLineFill", { bg = surface })

-- ========================
-- Material-ish Syntax
-- ========================
local syntax = {
	Comment = c.overlay1,
	String = c.green,
	Function = c.blue,
	Keyword = c.mauve,
	Type = c.yellow,
	Constant = c.peach,
	Identifier = c.teal,
	Boolean = c.yellow,
	Number = c.peach,
	Operator = c.text,
	PreProc = c.primary,
	Macro = c.secondary,
	ErrorMsg = c.error,
	Underlined = c.primary,
	Todo = c.secondary,
}
for group, color in pairs(syntax) do
	hl(0, group, { fg = "#" .. color, bg = "NONE" })
end

-- ========================
-- LSP & Diagnostics
-- ========================
local diag = {
	Error = c.error,
	Warn = c.peach,
	Info = c.blue,
	Hint = c.teal,
}
for kind, color in pairs(diag) do
	hl(0, "Diagnostic" .. kind, { fg = "#" .. color })
	hl(0, "DiagnosticVirtualText" .. kind, { fg = "#" .. color, bg = "NONE" })
end

hl(0, "LspReferenceText", { bg = "#" .. c.surface1 })
hl(0, "LspReferenceRead", { bg = "#" .. c.surface1 })
hl(0, "LspReferenceWrite", { bg = "#" .. c.surface1 })

-- ========================
-- Treesitter
-- ========================
local ts = {
	Comment = c.overlay1,
	String = c.green,
	Function = c.blue,
	Keyword = c.mauve,
	Type = c.yellow,
	Constant = c.peach,
	Identifier = c.teal,
	Boolean = c.yellow,
	Number = c.peach,
	Operator = c.text,
}

for group, color in pairs(ts) do
	hl(0, "TS" .. group, { fg = "#" .. color, bg = "NONE" })
end

-- ========================
-- Terminal Colors
-- ========================
for i = 0, 15 do
	vim.g["terminal_color_" .. i] = "#" .. c["term" .. i]
end

-- ========================
-- Optional: Telescope / NvimTree
-- ========================
local function set_plugin_hl(groups)
	for name, color in pairs(groups) do
		hl(0, name, { fg = "#" .. color, bg = surface })
	end
end

set_plugin_hl({
	TelescopeNormal = c.text,
	TelescopeBorder = c.overlay0,
	TelescopeSelection = c.primary,
	TelescopeMatching = c.primary,
	NvimTreeNormal = c.text,
	NvimTreeRootFolder = c.primary,
	NvimTreeFolderName = c.primary,
	NvimTreeGitDirty = c.peach,
	NvimTreeGitNew = c.green,
	NvimTreeGitDeleted = c.error,
})

-- ========================
-- Optional: Transparency toggle
-- ========================
vim.api.nvim_create_user_command("CaelestiaToggleTransparency", function()
	vim.g.caelestia_transparent = not vim.g.caelestia_transparent
	vim.cmd("colorscheme caelestia")
end, {})
