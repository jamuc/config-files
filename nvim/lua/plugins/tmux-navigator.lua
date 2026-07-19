return {
  -- Seamless tmux ↔ nvim pane/window navigation
  -- C-h/j/k/l work the same way in both tmux and nvim:
  --   - If there's an nvim split in that direction → go there
  --   - If not → switch to the adjacent tmux pane
  "christoomey/vim-tmux-navigator",
  keys = {
    { "<C-h>", "<cmd><C-U>TmuxNavigateLeft<CR>", desc = "Navigate left (tmux/nvim)" },
    { "<C-j>", "<cmd><C-U>TmuxNavigateDown<CR>", desc = "Navigate down (tmux/nvim)" },
    { "<C-k>", "<cmd><C-U>TmuxNavigateUp<CR>", desc = "Navigate up (tmux/nvim)" },
    { "<C-l>", "<cmd><C-U>TmuxNavigateRight<CR>", desc = "Navigate right (tmux/nvim)" },
    { "<C-\\>", "<cmd><C-U>TmuxNavigatePrevious<CR>", desc = "Navigate previous (tmux/nvim)" },
  },
}
