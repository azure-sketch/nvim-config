local M = {}

function M.setup()
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("SidebarGitDiff", { clear = true }),
    pattern = "CodeDiffRender",
    callback = function(event)
      -- 入力モードでも差分・マージ画面のタブごと閉じる。
      require("codediff").set_keymap(
        event.data.tabpage,
        { "n", "i" },
        "<C-w>",
        "<Cmd>tabclose<CR>",
        { desc = "Close diff view" }
      )
    end,
  })
end

return M
