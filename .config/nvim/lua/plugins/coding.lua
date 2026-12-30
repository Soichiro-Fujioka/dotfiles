return {
  {
    "saghen/blink.cmp",
    dependencies = { "moyiz/blink-emoji.nvim" },
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      opts.sources.default = opts.sources.default or { "lsp", "path", "snippets", "buffer" }
      if not vim.tbl_contains(opts.sources.default, "emoji") then
        table.insert(opts.sources.default, "emoji")
      end
      opts.sources.providers = vim.tbl_deep_extend("force", opts.sources.providers or {}, {
        emoji = {
          module = "blink-emoji",
          name = "Emoji",
          score_offset = 15,
          opts = { insert = true },
        },
      })
    end,
  },
  {
    "keaising/im-select.nvim",
    cond = function()
      return vim.fn.executable("im-select") == 1
    end,
    opts = {
      default_im_select = "com.apple.keylayout.ABC",
      set_default_events = { "VimEnter", "InsertEnter", "InsertLeave" },
      set_previous_events = {},
    },
  },
  -- {
  --   "folke/sidekick.nvim",
  --   opts = {
  --     cli = {
  --       tools = {
  --         codex = { cmd = { "codex", "--enable", "web_search" } },
  --       },
  --     },
  --   },
  --   keys = {
  --     {
  --       ";c",
  --       function()
  --         -- Use codex CLI flag (--enable web_search); avoid deprecated web_search_request mapping.
  --         require("sidekick.cli").toggle({ name = "codex", focus = true })
  --       end,
  --       desc = "Sidekick aider",
  --       mode = { "n" },
  --     },
  --     {
  --       ";a",
  --       function()
  --         -- Use codex CLI flag (--enable web_search); avoid deprecated web_search_request mapping.
  --         require("sidekick.cli").toggle({ name = "aider", focus = true })
  --       end,
  --       desc = "Sidekick Codex",
  --       mode = { "n" },
  --     },
  --   },
  -- },
}
