require("nvim-treesitter").install({ "swift", "lua", "vim", "vimdoc", "markdown" })

-- Enable treesitter highlighting + indentation for all filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    -- pcall so it silently skips if no parser is available
    pcall(vim.treesitter.start)
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
