local css = { validate = true, lint = { unknownAtRules = "ignore" } }

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        cssls = { settings = { css = css, scss = css, less = css } },

        pyright = { settings = { python = { analysis = { typeCheckingMode = "basic" } } } },

        vtsls = {
          -- Avoids LSP hangs inside tmux (seen on Next.js API routes)
          flags = vim.env.TMUX and { debounce_text_changes = 500 } or nil,
          settings = {
            typescript = {
              inlayHints = {
                parameterNames = { enabled = "all", suppressWhenArgumentMatchesName = true },
                variableTypes = { enabled = true },
              },
            },
          },
        },

        groovyls = {
          -- Detect Grails/Gradle projects that have no .git directory
          root_markers = {
            ".git",
            "build.gradle",
            "build.gradle.kts",
            "settings.gradle",
            "settings.gradle.kts",
            "gradlew",
            "Jenkinsfile",
          },
        },

        gradle_ls = {},
      },
    },
  },
}
