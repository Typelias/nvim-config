require("conform").setup({
  formatters_by_ft = {
    swift = { "swiftformat" },
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
})

vim.keymap.set({ "n", "v" }, "<leader>fc", function()
  require("conform").format({ async = true })
end, { desc = "Format" })
