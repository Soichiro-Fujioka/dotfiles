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
    "bombsimon/garmin-monkeyc.nvim",
    ft = "monkeyc",
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("monkeyc_lsp_keymaps", { clear = true }),
        callback = function(args)
          if vim.bo[args.buf].filetype ~= "monkeyc" then
            return
          end

          local monkeyc = require("garmin-monkeyc")
          vim.keymap.set("n", "K", monkeyc.hover, {
            buffer = args.buf,
            silent = true,
            desc = "Hover (Monkey C)",
          })
          vim.keymap.set("n", "gK", monkeyc.signature_help, {
            buffer = args.buf,
            silent = true,
            desc = "Signature Help (Monkey C)",
          })
          vim.keymap.set({ "n", "i" }, "<C-k>", monkeyc.signature_help, {
            buffer = args.buf,
            silent = true,
            desc = "Signature Help (Monkey C)",
          })
        end,
      })

      local configured = false
      local function setup_lsp(buf)
        if configured then
          return
        end

        local name = vim.api.nvim_buf_get_name(buf)
        if name == "" or not vim.fs.root(name, { "manifest.xml", ".git" }) then
          return
        end

        local capabilities
        local ok_blink, blink = pcall(require, "blink.cmp")
        if ok_blink then
          capabilities = blink.get_lsp_capabilities()
        else
          local ok_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
          if ok_cmp then
            capabilities = cmp_nvim_lsp.default_capabilities()
          end
        end

        configured = true
        require("garmin-monkeyc").setup({
          capabilities = capabilities,
          function_completion = "snippet",
          type_check_level = "Default",
        })
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("monkeyc_lsp_setup", { clear = true }),
        pattern = "monkeyc",
        callback = function(args)
          setup_lsp(args.buf)
        end,
      })

      setup_lsp(0)
    end,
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
