local function icon(codepoint)
  return vim.fn.nr2char(codepoint) .. " "
end

---@type LazySpec
return {
  "folke/todo-comments.nvim",

  event = "VeryLazy",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    signs = true,
    merge_keywords = false,

    keywords = {
      TODO = { icon = icon(0xf058), color = "todo" },
      FIXME = { icon = icon(0xf0238), color = "fixme" },
      NOTE = { icon = icon(0xf1fc), color = "note" },
      REVIEW = { icon = icon(0xf055), color = "review" },
      HACK = { icon = icon(0xf0e7), color = "hack" },
    },

    colors = {
      todo = { "#ffa500" },
      fixme = { "#ffff00" },
      note = { "#00bfff" },
      review = { "#008000" },
      hack = { "#800080" },
    },

    highlight = {
      before = "",
      keyword = "fg",
      after = "fg",
      -- "TODO:" のようにコロン付きだけを対象にする。
      pattern = [[.*<(KEYWORDS)\s*:]],
    },
    gui_style = { fg = "BOLD" },

    search = { pattern = [[\b(KEYWORDS):]] },
  },
}
