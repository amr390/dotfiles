-- Only what differs from LazyVim's defaults:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.g.mapleader = ","
vim.g.maplocalleader = "."

-- Also treat Gradle files as project root markers
vim.g.root_spec = { "lsp", { ".git", "lua", "build.gradle", "build.gradle.kts", "settings.gradle", "settings.gradle.kts", "gradlew" }, "cwd" }

vim.opt.relativenumber = false
