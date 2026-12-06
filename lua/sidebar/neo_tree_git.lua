local M = {}

local decorations = {
  ["?"] = { "U", "NeoTreeGitUntracked" },
  ["!"] = { "", "NeoTreeGitIgnored" },
  A = { "A", "NeoTreeGitAdded" },
  M = { "M", "NeoTreeGitModified" },
  T = { "M", "NeoTreeGitModified" },
  D = { "D", "NeoTreeGitDeleted" },
  R = { "R", "NeoTreeGitRenamed" },
  -- Reserve C for conflicts; display Git-detected copies as additions.
  C = { "A", "NeoTreeGitAdded" },
}

-- The name component also calls this function to obtain its Git highlight.
function M.git_status(config, node, state)
  if node.type == "message" or not node.path then
    return {}
  end
  if config.hide_when_expanded and node.type == "directory" and node:is_expanded() then
    return {}
  end

  local status = require("neo-tree.git").find_existing_status_code(node.path, state.git_base_by_worktree)
  if type(status) == "table" then
    status = status[1]
  end
  if not status or status == "" then
    return {}
  end

  local x, y = status:sub(1, 1), status:sub(2, 2)
  local decoration
  if require("neo-tree.git.parser").status_code_is_conflict(x, y) then
    decoration = { "C", "NeoTreeGitConflict" }
  else
    -- Worktree changes take precedence over index changes; never show two badges.
    local code = y ~= "" and y ~= "." and y ~= " " and y or x
    decoration = decorations[code]
  end
  if not decoration then
    return {}
  end

  return {
    text = decoration[1] == "" and "" or decoration[1] .. " ",
    highlight = decoration[2],
  }
end

-- Color values are shared with other Git views via theme.git_colors.
function M.highlights(hl, colors)
  local palette = require("theme.git_colors")

  hl.NeoTreeDirectoryName = { link = "NeoTreeFileName" }
  hl.NeoTreeRootName = { link = "NeoTreeFileName" }
  hl.NeoTreeGitModified = { fg = palette.modified }
  hl.NeoTreeGitAdded = { fg = palette.added }
  hl.NeoTreeGitUntracked = { fg = palette.untracked }
  hl.NeoTreeGitRenamed = { fg = palette.renamed }
  hl.NeoTreeGitDeleted = { fg = palette.deleted }
  hl.NeoTreeGitIgnored = { fg = palette.ignored }
  -- Composite the conflict color against Neo-tree's background instead of dropping alpha.
  local background = hl.NeoTreeNormal and hl.NeoTreeNormal.bg or colors.bg_sidebar
  if not background or background == "NONE" then
    background = colors.bg
  end
  hl.NeoTreeGitConflict = { fg = palette.conflict(background) }
end

return M
