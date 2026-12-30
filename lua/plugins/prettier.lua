-- YAML backup/template files (e.g. docker-compose.yml.backup, values.yaml.tmpl)
-- are not detected as `yaml` by filetype detection, which makes Prettier's
-- LazyVim condition fail. Detect them explicitly.
vim.filetype.add({
  pattern = {
    [".*%.ya?ml%..*"] = "yaml",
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
            -- so force the yaml parser for the yaml filetype.
            ft_parsers = { yaml = "yaml" },
          },
        },
      },
    },
  },
}
