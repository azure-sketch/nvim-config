return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
    },
    cmd = "Neogit",
    opts = {
      kind = "split",
      integrations = { diffview = true },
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
