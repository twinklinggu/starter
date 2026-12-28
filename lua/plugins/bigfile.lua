return {
  "folke/snacks.nvim",
  opts = {
    bigfile = {
      enabled = true,
      -- 设定阈值：超过 500KB 或平均单行超 1000 字符即触发降级
      size = 500 * 1024,
      line_length = 1000,
      setup = function(ctx)
        -- 1. 停止 LSP 与代码诊断（对标 VS Code 关闭语义分析）
        if vim.fn.exists(":LspStop") ~= 0 then
          vim.cmd("LspStop")
        end
        vim.diagnostic.enable(false, { bufnr = ctx.buf })

        -- 2. 禁用自动补全与词库扫描
        vim.b.completion = false

        -- 3. 禁用状态栏 Git Diff 计算
        if pcall(require, "gitsigns") then
          require("gitsigns").detach(ctx.buf)
        end

        -- 4. 关闭终端渲染杀手（折行、折叠、括号匹配高亮）
        vim.wo.wrap = false
        vim.wo.foldmethod = "manual"
        vim.wo.foldenable = false
        vim.cmd("NoMatchParen")

        -- 5. 保留基础正则高亮（类似 VS Code 关闭 Tree-sitter 后退回 TextMate 轻量高亮）
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(ctx.buf) then
            vim.bo[ctx.buf].syntax = vim.filetype.match({ buf = ctx.buf }) or ""
          end
        end)
      end,
    },
  },
}
