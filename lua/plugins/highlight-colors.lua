---@type LazySpec
return {
  "brenoprata10/nvim-highlight-colors",

  event = "VeryLazy",
  opts = {
    render = "virtual",
    virtual_symbol = "■",
    virtual_symbol_position = "inline",
    virtual_symbol_prefix = "",
    virtual_symbol_suffix = " ",
    enable_named_colors = true,
    enable_tailwind = true,
  },
  config = function(_, opts)
    if vim.lsp.document_color then
      vim.lsp.document_color.enable(false)
    end
    require("nvim-highlight-colors").setup(opts)
  end,
}
