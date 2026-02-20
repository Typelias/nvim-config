
-- In your plugins file (e.g. lua/plugins.lua), add bufferline to your vim.pack.add call:
vim.pack.add({
  "https://github.com/akinsho/bufferline.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  -- Autocomplete
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/echasnovski/mini.pairs",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/wojciech-kulik/xcodebuild.nvim",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

require("mini.pairs").setup() -- Setiing it up here as I currently do not need to configure it 😊
require("nvim-web-devicons").setup() -- Enable file icons


