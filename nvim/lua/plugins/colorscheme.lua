return {
  -- Catppuccin Mocha — LazyVim ships with catppuccin/nvim built-in
  {
    "catppuccin/nvim",
    opts = {
      flavour = "mocha",
      transparent_background = false,
      term_colors = true,
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        telescope = true,
        notify = false,
        indent_blankline = {
          enabled = true,
          colored_indent_levels = false,
        },
      },
    },
  },

  -- Tell LazyVim to use Catppuccin
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
