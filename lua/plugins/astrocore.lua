-- WSLではwin32yank経由でWindowsのクリップボードを使う。
local clipboard
if vim.fn.has "wsl" == 1 then
  local win32yank = "/usr/local/bin/win32yank.exe"

  clipboard = {
    name = "Windows clipboard via win32yank",

    copy = {
      ["+"] = { win32yank, "-i", "--crlf" },
      ["*"] = { win32yank, "-i", "--crlf" },
    },

    paste = {
      ["+"] = { win32yank, "-o", "--lf" },
      ["*"] = { win32yank, "-o", "--lf" },
    },

    cache_enabled = 0,
  }
end

---@type LazySpec
return {
  "AstroNvim/astrocore",

  ---@type AstroCoreOpts
  opts = {
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 },
      autopairs = true,
      cmp = true,
      diagnostics = true,
      highlighturl = true,
      notifications = true,
    },

    diagnostics = {
      virtual_text = true,
      underline = true,
      update_in_insert = true,
    },

    options = {
      opt = {
        number = true,
        relativenumber = false,
        signcolumn = "yes",
        spell = false,

        tabstop = 2,
        shiftwidth = 2,
        softtabstop = 2,
        expandtab = true,

        wrap = true,
        linebreak = true,
        breakindent = true,
        breakindentopt = "shift:2",

        list = true,
        listchars = { tab = "→ ", space = "·", trail = "·", nbsp = "␣" },

        cursorline = true,

        fileformat = "unix",
        fileformats = { "unix", "dos" },
        fileencodings = { "ucs-bom", "utf-8", "cp932", "euc-jp", "default" },
        foldcolumn = "1",

        laststatus = 3,
        splitkeep = "screen",

        -- Shift+移動で選択を開始・解除する。
        keymodel = { "startsel", "stopsel" },

        -- キーやマウスによる選択をSelectモードにする。
        -- 選択後の文字入力は、選択範囲の置き換えになる。
        selectmode = { "mouse", "key" },
        selection = "exclusive",

        mouse = "a",
      },

      g = {
        clipboard = clipboard,
      },
    },

    mappings = {
      n = {
        ["<Leader>e"] = false,
      },
    },

    treesitter = {
      ensure_installed = {
        "javascript",
        "typescript",
        "tsx",
        "jsdoc",
        "rust",
        "toml",
        "astro",
        "html",
        "css",
        "bash",
        "yaml"
      },
    },
  },

  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      once = true,
      callback = function()
        require("editor").setup()
      end,
    })
  end,
}
