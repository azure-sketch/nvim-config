---@type LazySpec
return {
  "folke/snacks.nvim",

  opts = {
    dashboard = { enabled = false },

    styles = {
      input = {
        keys = {
          i_esc = { "<Esc>", "cancel", mode = "i", expr = false },
          n_esc = { "<Esc>", "cancel", mode = "n", expr = false },
        },
      },
    },

    picker = {
      win = {
        input = {
          keys = {
            ["<Esc>"] = { "close", mode = { "n", "i" } },
            ["<Down>"] = { "list_down", mode = { "n", "i" } },
            ["<Up>"] = { "list_up", mode = { "n", "i" } },
            ["<CR>"] = { "confirm", mode = { "n", "i" } },
          },
        },

        list = {
          keys = {
            ["<Esc>"] = { "close", mode = { "n", "i" } },
          },
        },
      },
    },
  },
}
