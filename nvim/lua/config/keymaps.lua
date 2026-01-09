-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- NvimTree atajos
vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>e", ":NvimTreeFindFile<CR>", { desc = "Find current file in explorer" })

vim.keymap.set("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })

return {
  n = {
    ["<leader>db"] = {
      function()
        require("dap").toggle_breakpoint()
      end,
      desc = "Toggle Breakpoint",
    },
    ["<leader>dc"] = {
      function()
        require("dap").continue()
      end,
      desc = "Continue",
    },
    ["<leader>do"] = {
      function()
        require("dap").step_over()
      end,
      desc = "Step Over",
    },
    ["<leader>di"] = {
      function()
        require("dap").step_into()
      end,
      desc = "Step Into",
    },
  },
}
