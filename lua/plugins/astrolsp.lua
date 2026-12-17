---@type LazySpec
return {
  "AstroNvim/astrolsp",

  ---@type AstroLSPOpts
  opts = {
    features = {
      inlay_hints = true,
    },

    servers = {
      "vtsls",
      "eslint",
      "biome",
      "jsonls",
      "taplo",
      "astro",
      "html",
      "cssls",
      "tailwindcss",
      "bashls",
      "yamlls",
      "mise",
      "marksman",
      "lua_ls"
    },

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
