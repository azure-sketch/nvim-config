---@type LazySpec
return {
  "vuki656/package-info.nvim",

  dependencies = { "MunifTanjim/nui.nvim" },
  event = "BufRead package.json",

  ---@type table
  opts = {
    autostart = true,
    package_manager = "pnpm",
  },
}
