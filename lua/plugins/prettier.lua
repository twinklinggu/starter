-- YAML backup/template files (e.g. docker-compose.yml.backup, values.yaml.tmpl)
-- are not detected as `yaml` by filetype detection, which makes Prettier's
-- LazyVim condition fail. Detect them explicitly.
--
-- NOTE: vim.filetype.add 的 pattern 是 Lua pattern，且会被隐式首尾锚定（不要再写 ^/$）。
vim.filetype.add({
  pattern = {
    [".*%.ya?ml%.backup"] = "yaml",
    [".*%.ya?ml%.tmpl"] = "yaml",
    [".*%.ya?ml%.template"] = "yaml",
    [".*%.ya?ml%.tpl"] = "yaml",
  },
})

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        prettier = {
          options = {
            -- Prettier cannot infer the parser from names like *.yaml.backup,
            -- so force the yaml parser only for those extensions.
            ext_parsers = {
              backup = "yaml",
              tmpl = "yaml",
              template = "yaml",
              tpl = "yaml",
            },
          },
          -- 保留 --stdin-filepath，让 Prettier 仍能按文件名解析配置；
          -- 仅对上表中的扩展名追加 --parser。
          args = function(self, ctx)
            local ext = vim.fn.fnamemodify(ctx.filename, ":e")
            local parser = self.options.ext_parsers and self.options.ext_parsers[ext]
            if parser then
              return { "--stdin-filepath", "$FILENAME", "--parser", parser }
            end
            return { "--stdin-filepath", "$FILENAME" }
          end,
        },
      },
    },
  },
}
