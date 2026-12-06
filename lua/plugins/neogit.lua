return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "esmuellert/codediff.nvim",
    },
    cmd = "Neogit",
    init = function()
      -- Neovim から起動する git だけに status.showUntrackedFiles=all を適用し、
      -- 未追跡フォルダをファイル単位で表示する。
      vim.env.GIT_CONFIG_COUNT = "1"
      vim.env.GIT_CONFIG_KEY_0 = "status.showUntrackedFiles"
      vim.env.GIT_CONFIG_VALUE_0 = "all"
    end,
    opts = {
      kind = "split",
      diff_viewer = "codediff",
      integrations = { codediff = true },
      status = {
        -- neo-tree のバッジ表記(M/A/U/D/R/C)に揃える。
        mode_text = {
          M = "M", T = "M", N = "A", A = "A", C = "A",
          D = "D", R = "R", U = "C",
          DD = "C", AU = "C", UD = "C", UA = "C", DU = "C", AA = "C", UU = "C",
          ["?"] = "U",
        },
      },
    },
  },
}
