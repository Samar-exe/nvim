--==================================================================================================================
-- TITLE: lualine.nvim
-- LINK: https://github.com/nvim-lualine/lualine.nvim
-- DESC: A blazing fast and easy to configure neovim statusline plugin written in pure lua.
--==================================================================================================================
return {
  'nvim-lualine/lualine.nvim',
  config = function()
    require('lualine').setup({
      options = {
        theme = "rose-pine",
        icons_enabled = true,
        section_separators = {left = "", right = ""},
        component_separators = "|",
      },
    })
  end,
  dependencies = { 'nvim-tree/nvim-web-devicons' }
}
