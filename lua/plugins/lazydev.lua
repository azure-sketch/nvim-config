-- Neovim 設定（Lua）編集用に lua_ls の workspace.library を遅延設定する
---@type LazySpec
return {
  "folke/lazydev.nvim",
  ft = "lua",
  opts = {
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    },
  },
}
