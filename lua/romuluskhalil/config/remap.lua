-- Leave Insert Mode
vim.keymap.set("i", "jj", "<Esc>", { desc = "Leave insert mode" })

-- Instant Command Fill
vim.keymap.set("n", "<leader>cm", ":! ", { desc = "Instant command" })

-- Quit Remap
vim.keymap.set("n", "<leader>q", vim.cmd.quit, { desc = "Quit" })

-- Write Remap
vim.keymap.set("n", "<leader>w", vim.cmd.write, { desc = "Write" })
