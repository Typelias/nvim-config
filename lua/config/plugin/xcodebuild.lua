require("xcodebuild").setup({})

-- Keymaps
vim.keymap.set("n", "<leader>xp", "<cmd>XcodebuildPicker<cr>", { desc = "Xcode Picker" })
vim.keymap.set("n", "<leader>xb", "<cmd>XcodebuildBuild<cr>", { desc = "Xcode Build" })
vim.keymap.set("n", "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", { desc = "Xcode Build & Run" })
vim.keymap.set("n", "<leader>xt", "<cmd>XcodebuildTest<cr>", { desc = "Xcode Test" })
vim.keymap.set("n", "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", { desc = "Xcode Logs" })
vim.keymap.set("n", "<leader>xv", "<cmd>XcodebuildPreviewGenerateAndShow<cr>", { desc = "SwiftUI Preview" })
vim.keymap.set("n", "<leader>xV", "<cmd>XcodebuildPreviewToggle<cr>", { desc = "Toggle Preview" })
