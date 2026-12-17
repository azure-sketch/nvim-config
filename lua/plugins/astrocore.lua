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

        -- 全ウィンドウで1本のステータスラインにする。
        laststatus = 3,
        -- ウィンドウを開閉しても、画面上のテキスト位置を動かさない。
        splitkeep = "screen",
      },

      g = {},
    },

    -- Neo-tree を無効化したため、AstroNvim 既定のエクスプローラー用キーを外す。
    mappings = {
      n = {
        ["<Leader>e"] = false,
      },
    },

    treesitter = {
      ensure_installed = { "javascript", "typescript", "tsx", "jsdoc", "rust", "toml", "astro", "html", "css", "bash", "yaml" },
    },

    -- 自動保存などの編集動作は lua/editor/global/ に置く。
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
