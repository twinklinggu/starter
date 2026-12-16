local GREP_SOURCES = {
  grep = true,
  grep_word = true,
  grep_buffers = true,
}

--- 在 args 列表中移除指定参数集合，并可选追加一个新参数
---@param picker snacks.Picker
---@param remove_flags string[]
---@param add_flag? string
local function update_rg_args(picker, remove_flags, add_flag)
  local args = vim.deepcopy(picker.opts.args or {})
  args = vim.tbl_filter(function(v)
    return not vim.tbl_contains(remove_flags, v)
  end, args)
  if add_flag then
    table.insert(args, add_flag)
  end
  picker.opts.args = args
  picker:find()
end

local function make_rg_args(extra)
  local args = { "--ignore-case" } -- 大仓库建议去掉 --sort=path 以保留多线程
  if extra then
    vim.list_extend(args, extra)
  end
  return args
end

local stable_sort = {
  fields = {
    "score:desc",
    "file:asc",
    "idx",
  },
}

local grep_keys = {
  ["<A-w>"] = { "toggle_word_regexp", mode = { "i", "n" }, desc = "Toggle Word Regexp" },
  ["<A-c>"] = { "toggle_case_sensitive", mode = { "i", "n" }, desc = "Toggle Case Sensitive" },
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layout = {
          preset = "default",
          cycle = true,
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
            hidden = true,
            ignored = false,
            follow = false,
          },
          explorer = {
            hidden = true,
            ignored = true,
            auto_close = false,
          },
          grep = {
            hidden = true,
            ignored = false,
            args = make_rg_args(),
            sort = stable_sort,
            win = { input = { keys = grep_keys } },
          },
          grep_word = {
            hidden = true,
            ignored = false,
            args = make_rg_args({ "--word-regexp" }),
            sort = stable_sort,
            win = { input = { keys = grep_keys } },
          },
          grep_buffers = {
            hidden = true,
            args = make_rg_args(),
            sort = stable_sort,
            win = { input = { keys = grep_keys } },
          },
        },
        actions = {
          toggle_word_regexp = function(picker)
            if not GREP_SOURCES[picker.opts.source] then
              return
            end
            local args = picker.opts.args or {}
            local enabled = vim.tbl_contains(args, "--word-regexp") or vim.tbl_contains(args, "-w")
            local next_enabled = not enabled
            update_rg_args(picker, { "-w", "--word-regexp" }, next_enabled and "--word-regexp" or nil)
            vim.notify("Word Regexp: " .. (next_enabled and "ON" or "OFF"), vim.log.levels.INFO)
          end,
          toggle_case_sensitive = function(picker)
            if not GREP_SOURCES[picker.opts.source] then
              return
            end
            local args = picker.opts.args or {}
            local is_case_sensitive = vim.tbl_contains(args, "--case-sensitive") or vim.tbl_contains(args, "-s")
            local next_sensitive = not is_case_sensitive
            update_rg_args(
              picker,
              { "-i", "--ignore-case", "-s", "--case-sensitive" },
              next_sensitive and "--case-sensitive" or "--ignore-case"
            )
            if picker.matcher and picker.matcher.opts then
              picker.matcher.opts.ignorecase = not next_sensitive
            end
            vim.notify("Case Sensitive: " .. (next_sensitive and "ON" or "OFF"), vim.log.levels.INFO)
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
              ["<M-g>"] = { "toggle_live", mode = { "i", "n" } },
            },
          },
        },
      },
    },
  },
}
