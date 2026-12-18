local M = {}

function M.is_editable(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return false
  end
  if not vim.bo[buf].modifiable then
    return false
  end

  return vim.bo[buf].buftype == ""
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
