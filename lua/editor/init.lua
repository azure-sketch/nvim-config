local M = {}

local input = require("editor.scope")
local keymaps = require("editor.keymaps")

local is_editable = input.is_editable
local resume_input = input.resume

local function configure_buffer(buf)
  if not is_editable(buf) then
    return
  end

  -- 通常の編集ファイルだけを対象にする。
  if input.is_file_editor(buf) then
    keymaps.apply_file(buf, resume_input)
  end

  -- 通常ファイルに共通のキー。
  keymaps.apply_area(buf, resume_input)
end

-- 編集設定を適用した後、従来どおり入力復帰を予約する。
-- イベントごとの予約回数と処理順は変更しない。
local function schedule_editor_configuration(buf)
  vim.schedule(function()
    if vim.api.nvim_buf_is_valid(buf) then
      configure_buffer(buf)
    end

    resume_input()
  end)
end

function M.setup()
  require("editor.global.options").setup()
  require("editor.global.trim").setup()
  require("editor.global.autosave").setup()
  require("editor.global.autoread").setup()

  local group = vim.api.nvim_create_augroup(
    "Editor",
    { clear = true }
  )

  -- 新しく表示された編集バッファへ設定する。
  vim.api.nvim_create_autocmd({
    "BufEnter",
    "WinEnter",
    "FileType",
    "LspAttach",
  }, {
    group = group,
    callback = function(event)
      schedule_editor_configuration(event.buf)
    end,
  })

  -- Escや選択解除などでNormalへ戻っても、
  -- 編集領域なら入力状態へ戻す。
  vim.api.nvim_create_autocmd("ModeChanged", {
    group = group,
    pattern = "*:n",
    callback = resume_input,
  })

  keymaps.apply_global()

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      configure_buffer(buf)
    end
  end

  resume_input()
end

return M
