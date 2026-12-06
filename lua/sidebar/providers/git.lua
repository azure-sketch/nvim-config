return {
  name = "git",
  key = "<C-S-g>",
  desc = "Focus Git sidebar",

  match = function(buf)
    return vim.bo[buf].filetype == "NeogitStatus"
  end,

  open = function()
    require("neogit").open({ kind = "split" })
  end,

  -- edgy.nvim 用の表示情報。
  edgy = { title = "Git", help = "?:Help", ft = "NeogitStatus" },

  setup = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("SidebarGitBuffer", { clear = true }),
      pattern = "NeogitStatus",
      callback = function(event)
        vim.bo[event.buf].buflisted = false
      end,
    })

    require("sidebar.git_diff").setup()
  end,
}
