return {
  "olimorris/codecompanion.nvim",
  version = "^19.0.0",
  lazy = false,
  keys = {
    {
      "<leader>a",
      function()
        print("AI command executed")
      end,
      desc = "AI",
      mode = { "n", "v" },
    },
    { "<leader>ai", "<cmd>CodeCompanion<cr>", desc = "CodeCompanion Inline", mode = { "n", "v" } },
    { "<leader>ac", "<cmd>CodeCompanionChat<cr>", desc = "CodeCompanion Chat", mode = { "n", "v" } },
    { "<leader>al", "<cmd>CodeCompanionCLI<cr>", desc = "Open CLI interaction", mode = { "n", "v" } },
    { "<leader>aa", "<cmd>CodeCompanionActions<cr>", desc = "CodeCompanion Actions", mode = { "n", "v" } },
    {
      "<leader>ce",
      "<cmd>CodeCompanion #{selection} /explain<cr>",
      desc = "Explain the selected code",
      mode = { "v" },
    },
    { "<leader>af", "<cmd>CodeCompanion #{buffer} /fix<cr>", desc = "Fix the selected code", mode = { "v" } },
    {
      "<leader>cp",
      "<cmd>CodeCompanion #{diagnostics} /lsp<cr>",
      desc = "Explain the LSP diagnostics",
      mode = { "v" },
    },
  },
  opts = {
    interactions = {
      chat = {
        adapter = "claude_code",
      },
      inline = {
        adapter = "claude_code",
      },
    },
    cli = {
      agent = "claude",
      agents = {
        claude = {
          cmd = "claude",
          args = {},
          description = "Claude Code",
          provider = "terminal",
        },
      },
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
}
