return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layout = {
          preset = "default",
          cycle = true, -- 到列表首尾时循环跳转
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
          grep = {
            hidden = true,
            ignored = false,
          },
          explorer = {
            hidden = true,
            ignored = true, -- 文件树里可以看到被忽略的配置/日志
            auto_close = false,
          },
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
