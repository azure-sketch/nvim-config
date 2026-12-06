-- JS/TS 共通の inlay hint（TypeScript と JavaScript で同じ内容を使う）
local inlay_hints = {
  parameterNames = { enabled = "all", suppressWhenArgumentMatchesName = true },
  parameterTypes = { enabled = true },
  variableTypes = { enabled = true, suppressWhenTypeMatchesName = true },
  propertyDeclarationTypes = { enabled = true },
  functionLikeReturnTypes = { enabled = true },
  enumMemberValues = { enabled = true },
}

---@type vim.lsp.Config
return {
  settings = {
    typescript = {
      updateImportsOnFileMove = { enabled = "always" },
      -- 型エラーなどの診断メッセージを日本語で表示する
      locale = "ja",
      inlayHints = inlay_hints,
    },
    javascript = {
      updateImportsOnFileMove = { enabled = "always" },
      inlayHints = inlay_hints,
    },
    vtsls = { autoUseWorkspaceTsdk = true },
  },
}
