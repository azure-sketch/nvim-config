local M = {}

function M.setup()
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("SidebarGitDiff", { clear = true }),
    pattern = "CodeDiffRender",
    callback = function(event)
      -- 通常エディタの Ctrl+W と取り合わないよう、Alt+W を使う。
      require("codediff").set_keymap(event.data.tabpage, { "n", "i" }, "<A-w>", "<Cmd>tabclose<CR>", {
        desc = "Close diff view",
      })
    end,
  })
end

return M
