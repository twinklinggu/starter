-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt
opt.expandtab = true -- Tab 转换为空格
opt.tabstop = 4 -- Tab 显示宽度
opt.shiftwidth = 4 -- 自动缩进宽度
opt.softtabstop = 4 -- 插入/删除 Tab 时按 4 个空格处理
vim.g.lazyvim_lua_lsp = "emmylua_ls"
if vim.g.vscode then
    opt.clipboard = ""
    opt.signcolumn = "no"
    opt.laststatus = 0
else
    opt.clipboard = "unnamedplus"
    vim.g.clipboard = {
        name = "OSC 52",
        copy = {
            ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
            ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
        },
        paste = {
            ["+"] = function() end,
            ["*"] = function() end,
        },
    }
end
opt.wrap = true
opt.linebreak = true
opt.breakindent = true

opt.swapfile = false
opt.backup = false
opt.undofile = true
