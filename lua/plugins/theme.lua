return {
	"rose-pine/neovim",
  lazy = false,
  priority = 1000,
  name = "rosepine",
  config = function()
    require("rose-pine").setup({
      variant = "main",
      styles = {
        transparency = true
      }
    })
    vim.cmd('colorscheme rose-pine')
  end
}
