local M = {}

function M.close()
  local buf = vim.api.nvim_get_current_buf()
  local ok, err = pcall(function()
    -- listedの有無や残数によらずウィンドウを保持する公開APIを使う。
    -- forceは指定せず、未保存変更の確認とキャンセルを維持する。
    require("snacks").bufdelete({ buf = buf })
  end)

  if not ok then
    vim.notify(tostring(err), vim.log.levels.WARN)
  end
end

local function switch_buffer(direction, resume_input)
  vim.cmd("stopinsert")

  local ok, err = pcall(function()
    require("astrocore.buffer").nav(direction)
  end)

  if not ok then
    vim.notify(tostring(err), vim.log.levels.WARN)
  end

  resume_input()
end

local function new_file(resume_input)
  vim.cmd("stopinsert")

  -- 既存ファイルの未保存変更を残したまま、新しい編集バッファを作る。
  local new_buf = vim.api.nvim_create_buf(true, false)
  vim.api.nvim_set_current_buf(new_buf)

  resume_input()
end

M.switch = switch_buffer
M.new_file = new_file

return M
