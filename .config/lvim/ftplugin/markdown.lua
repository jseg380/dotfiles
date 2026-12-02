-------------------------------------------------------------------------------
-- Vim::Options
-------------------------------------------------------------------------------
require("lvim.lsp.manager").setup("vale_ls")



-------------------------------------------------------------------------------
-- Key mappings
-------------------------------------------------------------------------------

-- Assign keybindings local to the buffer 
local which_key = require("which-key")
which_key.register(
  {
    r = { "<cmd>LivePreview start<cr>", "Preview MD file" }
  },
  {
    prefix = "<leader>",
    buffer = vim.api.nvim_get_current_buf(),
  }
)
