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
            actions = {
              copy_path = function(_, item)
                local filepath = item and Snacks.picker.util.path(item)
                if not filepath then
                  return
                end
                local modify = vim.fn.fnamemodify
                local filename = modify(filepath, ":t")

                local results = {
                  filename,
                  modify(filepath, ":."),
                  filepath,
                  modify(filepath, ":~"),
                  modify(filename, ":r"),
                  modify(filename, ":e"),
                  "file://" .. filepath,
                }

                vim.ui.select({
                  "1. Filename: " .. results[1],
                  "2. Path relative to CWD: " .. results[2],
                  "3. Absolute path: " .. results[3],
                  "4. Path relative to HOME: " .. results[4],
                  "5. Filename without extension: " .. results[5],
                  "6. Extension of the filename: " .. results[6],
                  "7. File URI: " .. results[7],
                }, { prompt = "Choose to copy to clipboard:" }, function(choice)
                  if choice then
                    local i = tonumber(choice:sub(1, 1))
                    if i then
                      local result = results[i]
                      vim.fn.setreg("+", result)
                      vim.notify("Copied: " .. result)
                    else
                      vim.notify("Invalid selection")
                    end
                  else
                    vim.notify("Selection cancelled")
                  end
                end)
              end,
            },
            win = {
              list = {
                keys = {
                  ["y"] = "copy_path",
                },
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
