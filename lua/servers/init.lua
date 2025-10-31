vim.filetype.add({
	extension = {
		jsp = "html",
	},
})
local capabilities = require("cmp_nvim_lsp").default_capabilities()
local on_attach = require("utils.lsp").on_attach

require("servers.lua_ls")(capabilities, on_attach)
require("servers.ts_ls")(capabilities, on_attach)
require("servers.pyright")(capabilities, on_attach)
require("servers.bashls")(capabilities, on_attach)
require("servers.clangd")(capabilities, on_attach)
require("servers.emmet_ls")(capabilities, on_attach)
require("servers.jsonls")(capabilities, on_attach)
require("servers.lemminx")(capabilities, on_attach)
require("servers.html")(capabilities, on_attach)

require("servers.efm-langserver")(capabilities, on_attach)
