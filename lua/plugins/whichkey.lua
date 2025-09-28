--==================================================================================================================
-- TITLE: whichkey.nvim
-- LINK: https://github.com/folke/which-key.nvim
-- DESC: Keybind Help
--==================================================================================================================
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {},
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
