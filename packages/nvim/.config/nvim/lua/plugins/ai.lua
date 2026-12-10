return {
  {
    "olimorris/codecompanion.nvim",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions", "CodeCompanionCmd" },
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    opts = {
      interactions = {
        chat = {
          adapter = "ollama",
          keymaps = {
            send = { modes = { n = { "<CR>" } } },
            close = { modes = { n = "q", i = "<c-x>" } },
            stop = { modes = { n = "<c-x>" } },
          },
        },
        inline = { adapter = "ollama" },
      },
      adapters = {
        http = {
          ollama = function()
            return require("codecompanion.adapters").extend("ollama", {
              schema = { model = { default = "gemma4:26b" } },
            })
          end,
        },
      },
    },
  },
}
