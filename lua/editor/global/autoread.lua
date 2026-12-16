-- 外部ツール（scooter・lazygit・yazi等）によるファイル変更を、
-- 開いているバッファへ反映する。
local M = {}

function M.setup()
  vim.o.autoread = true

  vim.api.nvim_create_autocmd({
    "FocusGained",
    "BufEnter",
    "CursorHold",
    "CursorHoldI",
  }, {
    group = vim.api.nvim_create_augroup("EditorAutoRead", { clear = true }),
    desc = "Reload buffers changed on disk",
    callback = function()
      -- コマンドラインモード中は checktime が使えない。
      if vim.fn.mode() ~= "c" then
        vim.cmd "silent! checktime"
      end
    end,
  })

  vim.api.nvim_create_autocmd("FileChangedShellPost", {
    group = vim.api.nvim_create_augroup("EditorAutoReadNotify", { clear = true }),
    desc = "Notify when a buffer was reloaded",
    callback = function(event)
      vim.notify(
        "Reloaded: " .. vim.fn.fnamemodify(event.file, ":t"),
        vim.log.levels.INFO
      )
    end,
  })
end

return M
