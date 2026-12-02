-------------------------------------------------------------------------------
-- Running / Executing
-------------------------------------------------------------------------------

local run_python_program = function()
  local file = vim.fn.expand("%") -- Get the currently open file

  local Terminal = require("toggleterm.terminal").Terminal
  -- Create a new terminal instance
  local term = Terminal:new({
    cmd = string.format("python %s", file),
    direction = "float",
    close_on_exit = false,
  })

  -- Open the terminal and run the command
  term:toggle()
end



-------------------------------------------------------------------------------
-- Key mappings
-------------------------------------------------------------------------------

-- Assign keybindings local to the buffer 
local which_key = require("which-key")
which_key.register(
  {
    l = {
      f = { "<cmd>!ruff format --respect-gitignore --quiet %<CR>", "Format ruff" },
    },
    r = { run_python_program, "Run file in python" }
  },
  {
    prefix = "<leader>",
    buffer = vim.api.nvim_get_current_buf(),
  }
)
