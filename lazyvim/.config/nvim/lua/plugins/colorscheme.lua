return {
  {
    "catppuccin/nvim",
    lazy = true,
    name = "catppuccin",
    opts = {
      transparent_background = false,
      background = {
        light = "latte",
        dark = "macchiato",
      },
    },
  },
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = true,
    opts = {
      transparent = false,
    },
  },
  {
    "rose-pine/neovim",
    lazy = true,
    name = "rose-pine",
    opts = {
      dark_variant = "moon",
      dim_inactive_windows = true,
    },
  },
  {
    "mellow-theme/mellow.nvim",
    lazy = true,
    init = function()
      vim.g.mellow_highlight_overrides = {
        ["LspReferenceText"] = { link = "IlluminatedWordText" },
        ["LspReferenceRead"] = { link = "IlluminatedWordRead" },
        ["LspReferenceWrite"] = { link = "IlluminatedWordWrite" },
        ["Visual"] = { link = "IlluminatedWordText" },
        ["VisualNOS"] = { link = "IlluminatedWordText" },
      }
    end,
  },
  {
    "neanias/everforest-nvim",
    version = false,
    lazy = true,
    config = function()
      require("everforest").setup({})
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = function(_, opts)
      local theme = vim.env.NVIM_THEME
      local valid_themes = { "tokyonight", "catppuccin-nvim", "solarized-osaka", "rose-pine", "mellow", "everforest" }

      if vim.tbl_contains(valid_themes, theme) then
        opts.colorscheme = theme
      else
        vim.notify(
          "Unable to read theme from environment\nvariable or invalid theme.\nFalling back to 'tokyonight'.",
          vim.log.levels.WARN
        )
        opts.colorscheme = "tokyonight"
      end
    end,
  },
}
