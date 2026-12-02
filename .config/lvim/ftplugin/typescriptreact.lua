-------------------------------------------------------------------------------
-- Typescript configuration
-------------------------------------------------------------------------------
-- Get the directory of the current file (typescriptreact.lua)
local current_file = debug.getinfo(1, "S").source:sub(2)  -- Remove the "@" prefix
local current_dir = current_file:match("(.*/)")
local typescript_config = current_dir .. "typescript.lua"

-- Execute the typescript configuration file
dofile(typescript_config)
