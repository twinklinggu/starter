return {
  {
    "tpope/vim-sleuth",
    enabled = false,
  },
  {
    "nmac427/guess-indent.nvim",
    event = { "BufReadPost", "BufNewFile" }, -- 打开文件时自动加载，不影响启动速度
    opts = {
      auto_cmd = true, -- 打开缓冲区时自动探测
      override_editorconfig = false, -- 尊重项目中的 .editorconfig 配置
      filetype_exclude = {
        "netrw",
        "tutor",
      },
      buftype_exclude = {
        "help",
        "nofile",
        "terminal",
        "prompt",
      },
    },
  },
}
