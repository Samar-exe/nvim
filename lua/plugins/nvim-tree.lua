--==================================================================================================================
-- TITLE: nvim-tree
-- LINK: https://github.com/nvim-tree/nvim-tree.lua
-- DESC: A file explorer tree for neovim written in lua
--==================================================================================================================
return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  config = function()
    vim.cmd([[hi NvimTreeNormal guibg=NONE ctermbg=NONE]]) --Remove background color
    require("nvim-tree").setup({
      filters = {
        dotfiles = false, -- Show hidden files (dotfiles)
      },
      view = {
        adaptive_size = true,
      },
    })
  end,
}
