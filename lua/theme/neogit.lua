local M = {}

-- NeogitChange{Mode}{staged|unstaged} は基本グループへリンクされるため、基本グループだけ定義する。
function M.highlights(hl, colors)
  local palette = require("theme.git_colors")
  local conflict = { fg = palette.conflict(colors.bg) }

  hl.NeogitChangeModified = { fg = palette.modified }
  hl.NeogitChangeAdded = { fg = palette.added }
  hl.NeogitChangeNewFile = { fg = palette.added }
  hl.NeogitChangeCopied = { fg = palette.added }
  hl.NeogitChangeRenamed = { fg = palette.renamed }
  hl.NeogitChangeDeleted = { fg = palette.deleted }
  hl.NeogitChangeUnmerged = conflict
  hl.NeogitChangeUpdated = conflict
  hl.NeogitChangeUntrackeduntracked = { fg = palette.untracked }
end

return M
