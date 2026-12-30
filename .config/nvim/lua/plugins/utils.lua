return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[
           /\_/\       /\_/\       /\_/\       /\_/\       /\_/\
          ( o.o )     ( -.- )     ( ^.^ )     ( >.< )     ( =^= )
           > ^ <       > ^ <       > ^ <       > ^ <       > ^ <
        ┌─────────────────────────────────────────────────────────────┐
        │                  NEOVIM IS MY BEST FRIEND                   │
        └─────────────────────────────────────────────────────────────┘
]],
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
      image = {
        doc = {
          inline = true,
          float = true,
          max_width = 999,
          max_height = 80,
        },
        convert = {
          mermaid = function()
            local theme = vim.o.background == "light" and "neutral" or "dark"
            return { "-i", "{src}", "-o", "{file}", "-b", "transparent", "-t", theme, "-s", "5" }
          end,
        },
      },
      indent = { enabled = true },
      notifier = {
        enabled = true,
        timeout = 1000,
      },
      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
            layout = {
              layout = {
                position = "right",
              },
            },
          },
        },
      },
      scroll = {},
      zen = {
        win = {
          width = 160,
        },
      },
    },
  },
}
