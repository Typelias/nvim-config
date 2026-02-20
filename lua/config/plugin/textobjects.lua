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

local nav = require("util.navigation")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    local opts = { buffer = true, silent = true }

    -- Smart navigation: tries multiple treesitter targets, falls back to paragraph motion
    vim.keymap.set({ "n", "x", "o" }, "J", function() nav.smart_jump("next") end, opts)
    vim.keymap.set({ "n", "x", "o" }, "K", function() nav.smart_jump("prev") end, opts)
  end,
})
