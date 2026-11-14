return {
  -- GitHub Copilot
  {
    "github/copilot.vim",
    lazy = false,
  },

  -- Copilot Chat
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    build = "make tiktoken",
    cmd = { "CopilotChat", "CopilotChatToggle", "CopilotChatModels", "CopilotChatPrompts" },
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<cr>", mode = { "n", "v" }, desc = "CopilotChat 開閉" },
    },
    opts = {
      model = "auto",
    },
  },
}
