return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.filetype.add({
        extension = {
          mc = "monkeyc",
        },
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").monkeyc = {
            install_info = {
              url = "https://github.com/liinyun/tree-sitter-monkeyc",
              revision = "aa4e02f22a04c42fbe5be78ecea24f536ed168d6",
            },
          }
        end,
      })
    end,
    opts = {
      ensure_installed = { "monkeyc" },
    },
  },
  {
    "vinnymeller/swagger-preview.nvim",
    config = function()
      require("swagger-preview").setup({
        port = 8111,
        host = "localhost",
      })
    end,
    cmd = { "SwaggerPreview", "SwaggerPreviewStop", "SwaggerPreviewToggle" },
    build = "npm i && npm install swagger-ui-watcher -g",
  },
}
