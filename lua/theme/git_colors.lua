-- VS Code Tokyo Night: themes/tokyo-night-color-theme.json, gitDecoration.*
local M = {
  modified = "#6183bb",
  added = "#449dab",
  untracked = "#449dab",
  renamed = "#449dab",
  deleted = "#914c54",
  ignored = "#515670",
}

-- #e0af68cc を背景色に合成する。
function M.conflict(background)
  return require("tokyonight.util").blend("#e0af68", 0xcc / 0xff, background)
end

return M
