---@type vim.lsp.Config
return {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      -- Neovim のランタイム型は lazydev.nvim が注入するため、library は書かない
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
      completion = { callSnippet = "Replace" },
      hint = { enable = true },
    },
  },
}
