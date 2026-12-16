local M = {}

-- サイドバーの入力欄を廃止したため、入力領域は存在しない。
-- 呼び出し元の整理が済むまで、互換用として残す。
function M.is_input_area()
  return false
end

function M.is_editable(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return false
  end
  if not vim.bo[buf].modifiable then
    return false
  end

  return vim.bo[buf].buftype == ""
end

-- 通常ファイル用の編集機能を設定する対象か判定する。
function M.is_file_editor(buf)
  return M.is_editable(buf)
end

function M.resume()
  vim.schedule(function()
    local buf = vim.api.nvim_get_current_buf()
    if not M.is_editable(buf) or vim.fn.mode() ~= "n" then
      return
    end

    vim.cmd("startinsert")
  end)
end

return M
