-- agent-harness-neovim: Claude Code inside Neovim, via coder/claudecode.nvim.
--
-- claudecode.nvim runs a WebSocket server inside Neovim and starts `claude` in a split.
-- Claude connects back as an IDE, so it sees your open file and visual selection, and its
-- edits open as Neovim diffs you accept (<leader>aa / :w) or deny (<leader>ad / :q).
-- From a plain terminal you can also run `claude` and type /ide to attach to this Neovim.
--
-- Self-contained lazy.nvim spec: works with or without LazyVim's `ai.claudecode` extra.
return {
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {
      git_repo_cwd = true, -- start claude at the git root, not the buffer's dir
      terminal = {
        provider = "snacks",
        split_side = "right",
        split_width_percentage = 0.40,
      },
      diff_opts = {
        layout = "vertical",
        open_in_new_tab = false,
        keep_terminal_focus = false, -- jump into the diff so you can review it
      },
    },
    keys = {
      { "<leader>a", "", desc = "+ai", mode = { "n", "v" } },
      -- session
      { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
      { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
      { "<C-,>", "<cmd>ClaudeCodeFocus<cr>", mode = { "n", "t" }, desc = "Toggle focus Claude" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
      { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
      { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
      { "<leader>aS", "<cmd>ClaudeCodeStatus<cr>", desc = "Claude connection status" },
      -- context
      { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
      { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
      {
        "<leader>as",
        "<cmd>ClaudeCodeTreeAdd<cr>",
        desc = "Add file to Claude",
        ft = { "snacks_picker_list", "oil", "NvimTree", "neo-tree", "minifiles" },
      },
      -- diffs
      { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
      { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
      { "<leader>aq", "<cmd>ClaudeCodeCloseAllDiffs<cr>", desc = "Close all Claude diffs" },
    },
  },
}
