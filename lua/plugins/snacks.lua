local GREP_SOURCES = {
  grep = true,
  grep_word = true,
  grep_buffers = true,
}

-- ripgrep 参数集合
local RG_FLAGS = {
  word = {
    "-w",
    "--word-regexp",
  },
  case = {
    "-i",
    "--ignore-case",
    "-s",
    "--case-sensitive",
    "-S",
    "--smart-case",
  },
}

--- 在 args 列表中移除指定参数集合，并可选追加一个新参数
---@param picker snacks.Picker
---@param remove_flags string[]
---@param add_flag? string
local function update_rg_args(picker, remove_flags, add_flag)
  local args = vim.tbl_filter(function(v)
    return not vim.tbl_contains(remove_flags, v)
  end, picker.opts.args or {})

  if add_flag then
    args[#args + 1] = add_flag
  end

  picker.opts.args = args
  picker:refresh()
end

--- 生成 ripgrep 参数
---@param extra? string[]
---@return string[]
local function make_rg_args(extra)
  local args = { "--ignore-case" }

  if extra then
    vim.list_extend(args, extra)
  end

  return args
end

-- 搜索结果排序
local stable_sort = {
  fields = {
    "score:desc",
    "file:asc",
    "idx",
  },
}

-- Grep 专用快捷键
local grep_keys = {
  ["<A-w>"] = {
    "toggle_word_regexp",
    mode = { "i", "n" },
    desc = "Toggle Word Regexp",
  },
  ["<A-c>"] = {
    "toggle_case_sensitive",
    mode = { "i", "n" },
    desc = "Toggle Case Sensitive",
  },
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
          -- 项目列表
          projects = {
            format = function(item)
              return {
                { item.file, "SnacksPickerFile" },
              }
            end,
          },

          -- 文件搜索
          files = {
            hidden = true,
            ignored = false,
            follow = false,
          },

          -- 文件浏览器
          explorer = {
            hidden = true,
            ignored = true,
            auto_close = false,
          },

          -- 全局内容搜索
          grep = {
            hidden = true,
            ignored = false,
            args = make_rg_args(),
            sort = stable_sort,
            win = {
              input = {
                keys = grep_keys,
              },
            },
          },

          -- 单词搜索
          grep_word = {
            hidden = true,
            ignored = false,
            args = make_rg_args({ "--word-regexp" }),
            sort = stable_sort,
            win = {
              input = {
                keys = grep_keys,
              },
            },
          },

          -- 已打开文件搜索
          grep_buffers = {
            hidden = true,
            args = make_rg_args(),
            sort = stable_sort,
            win = {
              input = {
                keys = grep_keys,
              },
            },
          },
        },

        actions = {
          -- 切换单词匹配
          toggle_word_regexp = function(picker)
            if not GREP_SOURCES[picker.opts.source] then
              return
            end

            local args = picker.opts.args or {}

            local enabled = vim.tbl_contains(args, "--word-regexp")
              or vim.tbl_contains(args, "-w")

            local next_enabled = not enabled

            update_rg_args(
              picker,
              RG_FLAGS.word,
              next_enabled and "--word-regexp" or nil
            )

            vim.notify(
              "Word Regexp: " .. (next_enabled and "ON" or "OFF"),
              vim.log.levels.INFO
            )
          end,

          -- 切换大小写敏感
          toggle_case_sensitive = function(picker)
            if not GREP_SOURCES[picker.opts.source] then
              return
            end

            local args = picker.opts.args or {}

            local is_sensitive = vim.tbl_contains(args, "--case-sensitive")
              or vim.tbl_contains(args, "-s")

            local next_sensitive = not is_sensitive

            update_rg_args(
              picker,
              RG_FLAGS.case,
              next_sensitive and "--case-sensitive" or "--ignore-case"
            )

            vim.notify(
              "Case Sensitive: " .. (next_sensitive and "ON" or "OFF"),
              vim.log.levels.INFO
            )
          end,
        },

        -- 全局快捷键
        win = {
          preview = {
            wo = {
              wrap = true,
            },
          },

          input = {
            keys = {
              ["<C-j>"] = {
                "list_down",
                mode = { "i", "n" },
              },
              ["<C-k>"] = {
                "list_up",
                mode = { "i", "n" },
              },
              ["<M-g>"] = {
                "toggle_live",
                mode = { "i", "n" },
              },
            },
          },
        },
      },
    },
  },
}
