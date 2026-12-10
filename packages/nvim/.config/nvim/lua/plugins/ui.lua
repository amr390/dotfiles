return {
  { "craftzdog/solarized-osaka.nvim", opts = { transparent = false } },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "solarized-osaka",
      news = { lazyvim = false, neovim = false },
    },
  },

  {
    "folke/snacks.nvim",
    opts = {
      scroll = { enabled = false },
      dashboard = {
        preset = {
          header = [[                               
          ___     ___    ___   __  __ /\_\    ___ ___    
         / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\  
        /\ \/\ \/\  __//\ \_\ \ \ \_/ |\ \ \/\ \/\ \/\ \ 
        \ \_\ \_\ \____\ \____/\ \___/  \ \_\ \_\ \_\ \_\
         \/_/\/_/\/____/\/___/  \/__/    \/_/\/_/\/_/\/_/ 

      ]],
        },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_z = {}
    end,
  },
}
