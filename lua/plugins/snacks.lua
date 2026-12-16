--- 在 args 列表中增删某个 ripgrep 参数
---@param picker snacks.Picker
---@param flag string
---@return boolean enabled 切换后是否包含该参数
local function toggle_rg_flag(picker, flag)
  picker.opts.args = vim.deepcopy(picker.opts.args or {})
  local idx = vim.tbl_contains(picker.opts.args, flag)
  if idx then
    picker.opts.args = vim.tbl_filter(function(v)
      return v ~= flag
    end, picker.opts.args)
  else
    table.insert(picker.opts.args, flag)
  end
  picker:find()
  return not idx
end

local default_rg_args = {
  "--ignore-case",
  "--sort=path",
}

local stable_sort = {
  fields = { "score:desc", "file:asc", "idx" },
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layout = {
          preset = "default",
          cycle = true, -- 到列表首尾时循环跳转
        },
        matcher = {
          ignorecase = true,
          smartcase = false,
        },
        sources = {
          projects = {
            format = function(item)
              return {
                { item.file, "SnacksPickerFile" },
              }
            end,
          },
          files = {
            hidden = true, -- 显示 .env、.github 等点文件
            ignored = false, -- 仍遵循 .gitignore，避免扫出编译产物
            follow = false,
          },
          explorer = {
            hidden = true,
            ignored = true, -- 文件树里可以看到被忽略的配置/日志
            auto_close = false,
          },
          grep = {
            hidden = true,
            ignored = false,
            args = default_rg_args,
            sort = stable_sort,
          },
          grep_word = {
            args = vim.list_extend(vim.deepcopy(default_rg_args), { "--word-regexp" }),
            sort = stable_sort,
          },
          grep_buffers = {
            args = default_rg_args,
            sort = stable_sort,
          },
        },
        actions = {
          toggle_word_regexp = function(picker)
            local on = toggle_rg_flag(picker, "--word-regexp")
            vim.notify("Word Regexp: " .. (on and "ON" or "OFF"), vim.log.levels.INFO)
          end,
          toggle_case_sensitive = function(picker)
            picker.opts.args = vim.deepcopy(picker.opts.args or {})
            local is_ignore = vim.tbl_contains(picker.opts.args, "--ignore-case")
            picker.opts.args = vim.tbl_filter(function(v)
              return v ~= "--ignore-case" and v ~= "--case-sensitive"
            end, picker.opts.args)
            table.insert(picker.opts.args, is_ignore and "--case-sensitive" or "--ignore-case")
            picker:find()
            vim.notify("Case Sensitive: " .. (is_ignore and "ON" or "OFF"), vim.log.levels.INFO)
          end,
        },
        win = {
          preview = {
            wo = {
              wrap = true,
            },
          },
          input = {
            keys = {
              ["<C-j>"] = { "list_down", mode = { "i", "n" } },
              ["<C-k>"] = { "list_up", mode = { "i", "n" } },
              ["<A-g>"] = { "toggle_live", mode = { "i", "n" } },
              ["<A-w>"] = { "toggle_word_regexp", mode = { "i", "n" }, desc = "Toggle Word Regexp" },
              ["<A-c>"] = { "toggle_case_sensitive", mode = { "i", "n" }, desc = "Toggle Case Sensitive" },
            },
          },
        },
      },
    },
  },
}

