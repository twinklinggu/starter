
if vim.g.vscode then
  local vscode = require("vscode")

  -- 通用 VSCode 命令映射
  local function map(lhs, command, desc, mode)
    vim.keymap.set(mode or "n", lhs, function()
      vscode.call(command)
    end, { desc = desc, silent = true })
  end

  -- ==========================================================
  -- Explorer / Command Palette
  -- ==========================================================

  map("<leader>e", "workbench.view.explorer", "Explorer")
  map("<leader>sc", "workbench.action.showCommands", "Command Palette")

  -- ==========================================================
  -- Search
  -- ==========================================================

  -- 搜索光标下的单词
  vim.keymap.set("n", "<leader>sw", function()
    local word = vim.fn.expand("<cword>")

    local opts = {}
    if word ~= "" then
      opts = {
        args = {
          query = word,
          triggerSearch = true,
          matchWholeWord = true,
        },
      }
    end

    vscode.call("workbench.action.findInFiles", opts)
  end, { desc = "Search Word in Files", silent = true })

  -- ==========================================================
  -- File Management
  -- ==========================================================

  map("<leader>fr", "workbench.action.openRecent", "Recent Files")
  map("<leader>fb", "workbench.action.showAllEditors", "Open Editors")
  map("<leader>bd", "workbench.action.closeActiveEditor", "Close Editor")
  map("<leader>bo", "workbench.action.closeOtherEditors", "Close Other Editors")

  -- ==========================================================
  -- Diagnostics
  -- ==========================================================

  map("<leader>sd", "workbench.actions.view.problems", "Problems")

  -- ==========================================================
  -- Git
  -- ==========================================================

  map("<leader>gs", "workbench.view.scm", "Source Control")

  -- ==========================================================
  -- Code Formatting
  -- ==========================================================

  vim.keymap.set("x", "<leader>cF", function()
    vscode.call("editor.action.formatSelection")
  end, { desc = "Format Selection", silent = true })

  -- ==========================================================
  -- Code Folding
  -- ==========================================================

  map("zM", "editor.foldAll", "Fold All")
  map("zR", "editor.unfoldAll", "Unfold All")
  map("za", "editor.toggleFold", "Toggle Fold")
  map("zc", "editor.fold", "Fold")
  map("zo", "editor.unfold", "Unfold")
  map("zC", "editor.foldRecursively", "Fold Recursively")
  map("zO", "editor.unfoldRecursively", "Unfold Recursively")

  -- VS Code terminal
  map("<C-/>", "workbench.action.terminal.toggleTerminal", "Toggle Terminal")

  -- Command palette
  map("<leader>sc", "workbench.action.showCommands", "Command Palette")

  -- Find in files
  map("<leader>/", "workbench.action.findInFiles", "Find in Files")

  -- Save
  map("<leader>w", "workbench.action.files.save", "Save File")

  -- Format
  map("<leader>cf", "editor.action.formatDocument", "Format Document")

  -- Quick Fix
  map("<leader>ca", "editor.action.quickFix", "Code Actions")
end

