return {
  --{
  --  "rebelot/kanagawa.nvim",
  --  lazy = false,
  --  priority = 1000,
  --  opts = {
  --    transparent = true,
  --    overrides = function()
  --      return {
  --        NormalFloat = { bg = "none" },
  --        FloatBorder = { bg = "none" },
  --        FloatTitle  = { bg = "none" },
  --      }
  --    end,
  --  },
  --},

  {
    "hase9awa/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  {
    "scottmckendry/cyberdream.nvim",
    lazy = true,
    opts = {
      transparent = true,
    },
  },

  { 
    "RRethy/nvim-base16",
    lazy = true,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa",
    },
  },
}
