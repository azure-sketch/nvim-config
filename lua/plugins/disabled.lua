-- AstroNvim標準のうち、使わないプラグインを無効にする。
---@type LazySpec
return {
  -- ファイル管理は yazi、ターミナルとペイン移動は Zellij が担う。
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  { "akinsho/toggleterm.nvim", enabled = false },
  { "smart-splits-nvim/smart-splits.nvim", enabled = false },

  -- デバッガ。一部だけ無効にすると mason-nvim-dap の設定でエラーになるため、まとめて無効にする。
  { "mfussenegger/nvim-dap", enabled = false },
  { "rcarriga/nvim-dap-ui", enabled = false },
  { "rcarriga/cmp-dap", enabled = false },
  { "jay-babu/mason-nvim-dap.nvim", enabled = false },

  -- 整形・診断は LSP で行う。
  { "nvimtools/none-ls.nvim", enabled = false },
  { "jay-babu/mason-null-ls.nvim", enabled = false },

  -- カラースキームは tokyonight を使う。
  { "AstroNvim/astrotheme", enabled = false },
}
