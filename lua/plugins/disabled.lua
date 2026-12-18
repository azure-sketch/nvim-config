-- AstroNvim標準のうち、使わないプラグインを無効にする。
-- ファイル管理は yazi、ターミナルは Zellij が担う。
---@type LazySpec
return {
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  { "akinsho/toggleterm.nvim", enabled = false },
}
