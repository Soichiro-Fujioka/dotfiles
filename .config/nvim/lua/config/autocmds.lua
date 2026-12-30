-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  command = "set nopaste",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("disable_auto_comment", { clear = true }),
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})

vim.api.nvim_create_user_command("ObsidianCommit", function()
  local message = "vault backup: " .. os.date("%Y-%m-%d %H:%M:%S")
  local git_command = 'git add . && git commit -m "' .. message .. '" > /dev/null 2>&1'
  if os.execute(git_command) ~= 0 then
    print("ObsidianCommit failed")
  else
    print("Valut committed")
  end
end, { nargs = 0 })
