return {
  "folke/snacks.nvim",
  opts = {
    bigfile = {
      enabled = true,
      -- 设定阈值：超过 500KB 或平均单行超 1000 字符即触发降级
      size = 500 * 1024,
      line_length = 1000,
      setup = function(ctx)
        vim.b[ctx.buf].bigfile = true

        -- 1. 解除当前 buffer 的 LSP，并阻止之后 attach 的客户端
        --    （Neovim 0.12+ 上 nvim-lspconfig 不再定义 :LspStop，不能依赖它）
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = ctx.buf })) do
          vim.lsp.buf_detach_client(ctx.buf, client.id)
        end
        vim.api.nvim_create_autocmd("LspAttach", {
          buffer = ctx.buf,
          callback = function(ev)
            vim.lsp.buf_detach_client(ctx.buf, ev.data.client_id)
          end,
        })
        vim.diagnostic.enable(false, { bufnr = ctx.buf })

        -- 2. 禁用自动补全与词库扫描
        vim.b[ctx.buf].completion = false

        -- 3. 禁用状态栏 Git Diff 计算
        if pcall(require, "gitsigns") then
          require("gitsigns").detach(ctx.buf)
        end

        -- 4. 关闭终端渲染杀手（折行、折叠、括号匹配高亮）及 Snacks 默认降级项
        vim.wo.wrap = false
        vim.wo.foldmethod = "manual"
        vim.wo.foldenable = false
        vim.wo.conceallevel = 0
        vim.wo.statuscolumn = ""
        vim.b[ctx.buf].minihipatterns_disable = true
        vim.b[ctx.buf].minianimate_disable = true
        if vim.fn.exists(":NoMatchParen") ~= 0 then
          vim.cmd("NoMatchParen")
        end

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
