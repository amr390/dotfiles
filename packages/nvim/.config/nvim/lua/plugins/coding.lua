return {
  -- Extra debug configurations (adapters come from LazyVim's typescript and java extras)
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")

      for _, language in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
        dap.configurations[language] = dap.configurations[language] or {}
        vim.list_extend(dap.configurations[language], {
          {
            name = "Next.js: debug server",
            type = "pwa-node",
            request = "launch",
            program = "${workspaceFolder}/node_modules/next/dist/bin/next",
            runtimeArgs = { "--inspect" },
            skipFiles = { "<node_internals>/**", "**/node_modules/**" },
            serverReadyAction = {
              action = "debugWithChrome",
              killOnServerStop = true,
              pattern = "- Local:.+(https?://.+)",
              uriFormat = "%s",
              webRoot = "${workspaceFolder}",
            },
            cwd = "${workspaceFolder}/packages/web",
          },
          {
            name = "Next.js: debug client-side",
            type = "pwa-chrome",
            request = "launch",
            url = "http://localhost:3000",
            webRoot = "${workspaceFolder}",
            sourceMaps = true,
            sourceMapPathOverrides = { ["webpack://_N_E/*"] = "${webRoot}/*" },
          },
        })
      end

      -- Groovy/Grails: start with `./gradlew bootRun --debug-jvm`, then attach on 5005
      dap.configurations.groovy = dap.configurations.groovy
        or {
          { type = "java", request = "attach", name = "Debug (Attach) - Remote", hostName = "127.0.0.1", port = 5005 },
        }
    end,
  },

  -- Groovy formatting and linting
  { "mason-org/mason.nvim", opts = { ensure_installed = { "npm-groovy-lint" } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { groovy = { "npm-groovy-lint" } } } },
  { "mfussenegger/nvim-lint", optional = true, opts = { linters_by_ft = { groovy = { "npm-groovy-lint" } } } },

  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "graphql", "groovy", "htmldjango" } } },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    keys = { { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "DiffView" } },
    opts = {},
  },
}
