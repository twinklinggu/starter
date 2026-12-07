
return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          projects = {
            format = function(item)
              return {
                { item.file, "SnacksPickerFile" },
              }
            end,
          },
        },
      },
    },
  },
}

