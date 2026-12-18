-- AstroNvim標準のうち、使わないプラグインを無効にする。
---@type LazySpec
return {
  { "nvim-neo-tree/neo-tree.nvim",         enabled = false },
  { "akinsho/toggleterm.nvim",             enabled = false },
  { "smart-splits-nvim/smart-splits.nvim", enabled = false },

  { "mfussenegger/nvim-dap",               enabled = false },
  { "rcarriga/nvim-dap-ui",                enabled = false },
  { "rcarriga/cmp-dap",                    enabled = false },
  { "jay-babu/mason-nvim-dap.nvim",        enabled = false },

  { "nvimtools/none-ls.nvim",              enabled = false },
  { "jay-babu/mason-null-ls.nvim",         enabled = false },

  { "AstroNvim/astrotheme",                enabled = false },
}
