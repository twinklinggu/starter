-- ~/.config/nvim/lua/config/keymaps.lua 或你的自定义配置中
if vim.g.vscode then
  local vscode = require("vscode")

  -- 文件浏览器 (对应 <leader>e)
  vim.keymap.set("n", "<leader>e", function()
     vscode.call("workbench.view.explorer")
  end, { desc = "Reveal in Explorer" })

  -- 终端切换 (LazyVim 默认 <C-/> 或 <leader>ft 可能失效)
  vim.keymap.set("n", "<C-/>", function()
    vscode.call("workbench.action.terminal.toggleTerminal")
  end, { desc = "Toggle Terminal" })

  -- 全局搜索 (类似 LazyVim 的 <leader>/ 或 <leader>sg)
  vim.keymap.set("n", "<leader>/", function()
    vscode.call("workbench.action.findInFiles")
  end, { desc = "Find in Files" })

  -- 命令面板 (替代 LazyVim 的 <leader>sC 等)
  vim.keymap.set("n", "<leader>sc", function()
    vscode.call("workbench.action.showCommands")
  end, { desc = "Command Palette" })

  -- <leader>sw = 在文件中搜索光标下的单词（模拟 LazyVim 的 grep_string）
  vim.keymap.set("n", "<leader>sw", function()
    local word = vim.fn.expand("<cword>") -- 获取光标下的单词
    if word ~= "" then
      vscode.action("workbench.action.findInFiles", {
        args = { query = word, triggerSearch = true },
      })
    else
      vscode.action("workbench.action.findInFiles") -- 没有单词时打开空白搜索面板
    end
  end, { desc = "Search word under cursor in files" })
end
