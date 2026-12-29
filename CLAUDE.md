# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal Neovim configuration built on [LazyVim](https://lazyvim.github.io). Plugin management is `lazy.nvim`; LazyVim extras are declared in `lazyvim.json` (not in Lua).

## Structure

- `init.lua` — only calls `require("config.lazy")`.
- `lua/config/lazy.lua` — bootstraps `lazy.nvim`, imports LazyVim defaults (`lazyvim.plugins`), then every spec module under `lua/plugins/` (auto-imported, no manual registration). Custom plugins are `lazy = false` by default.
- `lua/config/{options,keymaps,autocmds}.lua` — LazyVim hooks for core options, keymaps, and autocmds, loaded automatically.
- `lua/plugins/*.lua` — one file per concern, each returning a lazy.nvim spec. They mostly *override* LazyVim plugins by name (e.g. `folke/snacks.nvim`, `saghen/blink.cmp`, `neovim/nvim-lspconfig`, `LazyVim/LazyVim`) with `opts` tables that LazyVim merges via `tbl_deep_extend`; lists are replaced, not concatenated. `example.lua` is disabled (`if true then return {} end`) — ignore it.
- `lazyvim.json` — enabled LazyVim extras (languages, formatters, editor features). Add/remove language support here rather than writing plugin specs.
- `.emmyrc.json` — EmmyLua (`emmylua_ls`) analyzer settings. Lua language server is switched from `lua_ls` to `emmylua_ls` via `vim.g.lazyvim_lua_lsp = "emmylua_ls"` in `lua/config/options.lua`.

## Notable conventions

- VSCode compatibility: `options.lua` and `keymaps.lua` branch on `vim.g.vscode` — when running as a VS Code Neovim plugin, options are minimized and keymaps delegate to VS Code commands via `require("vscode").call(...)`. Keep this branch in mind when changing keymaps/options.
- Clipboard outside VS Code uses OSC 52 for copy and disables paste (`vim.g.clipboard`).
- `lua/config/autocmds.lua` disables autoformat for the `lua` filetype.
- Big-file handling (`lua/plugins/bigfile.lua`) overrides Snacks `bigfile` and degrades LSP/diagnostics/folding above 500KB or lines >1000 chars.
- `lua/plugins/snacks.lua` defines custom Snacks picker sources (`files`, `grep`, `grep_word`, `grep_buffers`, `explorer`, `projects`) and Alt+w / Alt+c toggles that mutate the picker's ripgrep `args` and refresh.
- Formatting: StyLua config in `stylua.toml` (2 spaces, 120 cols). Note `options.lua` sets `tabstop/shiftwidth = 4` for editing, which differs from StyLua's 2-space style.

## Commands

- Validate the config loads cleanly (headless, exits non-zero on error):
  `nvim --headless "+qa"` (add `+Lazy! sync` to install missing plugins, or `+Lazy! check`).
- Health check: `nvim --headless "+checkhealth" +qa`.
- Format a Lua file: `~/.local/share/nvim/mason/bin/stylua <file>` (Mason-installed, not on `PATH` by default); no linter is configured in the repo.
- Interactive management: `:Lazy` (plugin UI), `:Lazy update`, `:Mason` (LSP/formatter installs).
- No test suite exists.

## Notes

- `lazy-lock.json` is in `.gitignore` and untracked — plugin versions are not pinned by the repo.
