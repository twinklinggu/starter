-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.expandtab = true      -- Tab 转换为空格
vim.opt.tabstop = 4           -- Tab 显示宽度
vim.opt.shiftwidth = 4        -- 自动缩进宽度
vim.opt.softtabstop = 4       -- 插入/删除 Tab 时按 4 个空格处理
if not vim.g.vscode then
    vim.g.clipboard = "osc52"
    vim.opt.clipboard = "unnamedplus"
end
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
