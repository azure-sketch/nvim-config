---@type LazySpec
return {
  "AstroNvim/astrocore",

  ---@type AstroCoreOpts
  opts = {
    commands = {
      JsonSortKeys = {
        function(args) require("editor.file.json_sort").run(args) end,
        range = true,
        desc = "Sort JSON",
      },
    },
  },
}
