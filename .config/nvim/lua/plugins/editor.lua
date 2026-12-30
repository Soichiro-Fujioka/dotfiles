-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/plugins/extras/editor/dial.lua
local M = {}
function M.dial(increment, g)
  local mode = vim.fn.mode(true)
  -- Use visual commands for VISUAL 'v', VISUAL LINE 'V' and VISUAL BLOCK '\22'
  local is_visual = mode == "v" or mode == "V" or mode == "\22"
  local func = (increment and "inc" or "dec") .. (g and "_g" or "_") .. (is_visual and "visual" or "normal")
  local group = vim.g.dials_by_ft[vim.bo.filetype] or "default"
  return require("dial.map")[func](group)
end

return {
  {
    "folke/flash.nvim",
    enabled = false,
  },
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader><space>", false },
      {
        "sf",
        function()
          Snacks.explorer()
        end,
        desc = "Explorer Snacks (Root Dir)",
      },
      {
        ";f",
        function()
          Snacks.picker.files({
            hidden = true,
            ignored = false,
            exclude = { ".git" },
          })
        end,
        desc = "Find Files (Root Dir)",
      },
      {
        ";r",
        function()
          Snacks.picker.grep({
            hidden = true,
          })
        end,
        desc = "Grep (Root Dir)",
      },
    },
  },
  {
    "folke/trouble.nvim",
    keys = {
      { ";e", "<cmd>Trouble diagnostics toggle<Return>", desc = "Diagnostics (Trouble)" },
    },
  },
  {
    "monaqa/dial.nvim",
    keys = {
      {
        "<C-d>",
        function()
          return M.dial(true)
        end,
        expr = true,
        desc = "Increment",
        mode = { "n", "v" },
      },
      {
        "<C-s>",
        function()
          return M.dial(false)
        end,
        expr = true,
        desc = "Decrement",
        mode = { "n", "v" },
      },
    },
  },
  {
    "dlyongemallo/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
    keys = {
      { ";d", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
      { ";h", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
      { ";H", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview Branch History" },
      { ";q", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = {
          layout = "diff2_horizontal",
        },
        merge_tool = {
          layout = "diff3_horizontal",
          disable_diagnostics = true,
        },
      },
    },
  },
}
