-------------------------------------------------------------------------------
-- Vim::Options
-------------------------------------------------------------------------------

do
  local spaces = 2
  vim.opt_local.tabstop = spaces
  vim.opt_local.shiftwidth = spaces
  vim.opt_local.softtabstop = spaces
end



-------------------------------------------------------------------------------
-- LSP
-------------------------------------------------------------------------------

-- Setup prettier for formatting the file
require("lvim.lsp.manager").setup("prettier")



-------------------------------------------------------------------------------
-- Key mappings
-------------------------------------------------------------------------------

-- Assign keybindings local to the buffer 
local which_key = require("which-key")
which_key.register(
  {
    l = {
      f = { ":silent! !prettier --write --log-level=silent %<CR>", "Format with Prettier" },
    },
  },
  {
    prefix = "<leader>",
    buffer = vim.api.nvim_get_current_buf(),
  }
)
