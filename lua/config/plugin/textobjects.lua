require("nvim-treesitter-textobjects").setup({
  move = {
    enable = true,
    set_jumps = true,
    goto_next_start = {
      ["J"] = "@function.outer",
    },
    goto_previous_start = {
      ["K"] = "@function.outer",
    },
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    local ts = require("nvim-treesitter-textobjects.move")
    local opts = { buffer = true, silent = true }

    vim.keymap.set({ "n", "x", "o" }, "J", function() ts.goto_next_start("@function.outer", "textobjects") end, opts)
    vim.keymap.set({ "n", "x", "o" }, "K", function() ts.goto_previous_start("@function.outer", "textobjects") end, opts)
  end,
})
