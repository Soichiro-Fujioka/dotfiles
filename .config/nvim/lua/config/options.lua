vim.opt.title = true
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.backup = false
vim.opt.hlsearch = true
vim.opt.showcmd = true
vim.opt.scrolloff = 10
vim.opt.expandtab = true
vim.opt.shell = "fish"
vim.opt.swapfile = false
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smarttab = true
vim.opt.breakindent = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.wrap = false
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.path:append({ "**" })
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.signcolumn = "yes"
vim.opt.spelllang = { "en", "cjk" }
vim.opt.clipboard = "unnamedplus"

local wsl_clipboard_copy = vim.fn.expand("~/.config/wsl/clipboard-copy")
local wsl_clipboard_paste = vim.fn.expand("~/.config/wsl/clipboard-paste")
if
  vim.fn.has("wsl") == 1
  and vim.fn.filereadable(wsl_clipboard_copy) == 1
  and vim.fn.filereadable(wsl_clipboard_paste) == 1
then
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = {
      ["+"] = { "sh", wsl_clipboard_copy },
      ["*"] = { "sh", wsl_clipboard_copy },
    },
    paste = {
      ["+"] = { "sh", wsl_clipboard_paste },
      ["*"] = { "sh", wsl_clipboard_paste },
    },
    cache_enabled = 0,
  }
end

-- Use snacks.nvim as the default picker and blink.cmp as the completion engine
vim.g.lazyvim_picker = "snacks"
vim.g.lazyvim_cmp = "blink.cmp"

-- Enable the option to require a Prettier config file
-- If no prettier config file is found, the formatter will not be used
vim.g.lazyvim_prettier_needs_config = true
