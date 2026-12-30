return {
  "stevearc/conform.nvim",
  keys = {
    {
      "gf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = "",
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      -- ["python"] = { "ruff" },
      ["markdown"] = { "prettier" },
      ["typescript"] = { "prettier" },
      ["typescriptreact"] = { "prettier" },
    },
    formatters = {
      prettier = {
        command = function()
          local local_prettier = "./node_modules/.bin/prettier"
          if vim.fn.filereadable(local_prettier) == 1 then
            return local_prettier
          end
          return "prettier"
        end,
        args = { "--stdin-filepath", "$FILENAME" },
      },
    },
  },
}
