---@type LazySpec
return {
  "AstroNvim/astrolsp",

  ---@type AstroLSPOpts
  opts = {
    -- 起動時から inlay hint を表示する（ヒントを返すのは vtsls・lua_ls・rust-analyzer。設定は各サーバー側）
    features = {
      inlay_hints = true,
    },

    -- 有効にする言語サーバー（サーバー固有の設定は after/lsp/ に置く）
    -- eslint・biome は、プロジェクトに設定ファイルがあるときだけ起動する（nvim-lspconfig の root_dir）
    -- Rust の rust-analyzer は rustaceanvim が起動するので、ここには書かない
    -- mise は mise 本体の `mise lsp` を使う（Mason では入れない。設定は after/lsp/mise.lua）
    -- lua_ls は Neovim 設定（Lua）の編集用（設定は after/lsp/lua_ls.lua、API 補完は plugins/lazydev.lua）
    servers = { "vtsls", "eslint", "biome", "jsonls", "taplo", "astro", "html", "cssls", "tailwindcss", "bashls", "yamlls", "mise", "marksman", "lua_ls" },

    -- LSP のファイル操作通知（import 自動更新などに必要）
    file_operations = {
      operations = {
        dynamicRegistration = true,
        willRename = true,
        didRename = true,
        willCreate = true,
        didCreate = true,
        willDelete = true,
        didDelete = true,
      },
    },

    -- 整形を担当するサーバー
    --   JS/TS: Biome のみ
    --   astro: Biome のみ（html.experimentalFullSupportEnabled が必要。astro サーバーは Prettier がないため使わない）
    --   html: html サーバーのみ（Biome は整形しない）
    --   css・JSON: Biome が接続していれば Biome、なければ cssls・jsonls
    --   Lua: lua_ls 組み込みの整形（StyLua は導入しない）
    -- 保存時の整形（既定の有効）は変更しない。
    formatting = {
      disabled = { "vtsls", "eslint" },
      filter = function(client)
        local bufnr = vim.api.nvim_get_current_buf()
        local filetype = vim.bo[bufnr].filetype
        if filetype == "astro" then return client.name == "biome" end
        if filetype == "html" then return client.name == "html" end
        if client.name == "jsonls" or client.name == "cssls" then
          return #vim.lsp.get_clients { bufnr = bufnr, name = "biome" } == 0
        end
        return true
      end,
    },
  },
}
