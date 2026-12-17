---@type LazySpec
return {
  "saecki/crates.nvim",

  event = "BufRead Cargo.toml",
  ---@type crates.UserConfig
  opts = {
    lsp = {
      enabled = true,
      actions = true,
      completion = true,
      hover = true,
    },
  },
}
