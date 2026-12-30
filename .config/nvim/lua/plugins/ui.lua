return {
  {
    "folke/noice.nvim",
    -- borrowed from https://github.com/craftzdog/dotfiles-public/blob/master/.config/nvim/lua/plugins/ui.lua
    opts = function(_, opts)
      table.insert(opts.routes, {
        filter = {
          event = "notify",
          find = "No information available",
        },
        opts = {
          skip = true,
        },
      })
    end,
  },
  {
    "akinsho/bufferline.nvim",
    keys = {
      { "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
      { "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
    },
    opts = {
      options = {
        always_show_bufferline = true,
        close_icon = "",
        buffer_close_icon = "",
        style_preset = function()
          local bufferline = require("bufferline")
          return bufferline.style_preset.minimal
        end,
      },
    },
  },
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<C-c>",
        function()
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.bo[buf].buflisted and vim.fn.bufwinid(buf) == -1 then
              Snacks.bufdelete.delete(buf)
            end
          end
        end,
        desc = "Remove hidden buffers",
      },
    },
  },
  {
    "nvim-mini/mini.animate",
    enabled = false,
    opts = function(_, opts)
      opts.scroll = {
        enable = false,
      }
    end,
  },
  {
    "simeji/winresizer",
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        section_separators = { left = "", right = "" },
        theme = {
          normal = {
            a = { fg = "#fabd2f", bg = "#5a5b3f", gui = "bold" },
            b = { fg = "#d5c4a1", bg = "#5a5b3f" },
            c = { fg = "#d5c4a1", bg = "#5a5b3f" },
          },
          insert = {
            a = { fg = "#b8bb26", bg = "#454634", gui = "bold" },
          },
          inactive = {
            a = { fg = "#d5c4a1", bg = "NONE" },
            b = { fg = "#928374", bg = "NONE" },
            c = { fg = "#928374", bg = "NONE" },
          },
        },
      },
      sections = {
        lualine_a = {
          { "mode", separator = { left = "" }, right_padding = 2 },
        },
        lualine_z = {
          function()
            return " " .. os.date("%T")
          end,
        },
      },
      inactive_sections = {
        lualine_a = { "filename" },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {},
      },
    },
  },
  {
    "brianhuster/live-preview.nvim",
    dependencies = {
      "folke/snacks.nvim",
    },
  },
}
