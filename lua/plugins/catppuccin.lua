-- Plugin to get catpuccin 
-- This gets the config from the config/catpuccin folder
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("config.catppuccin") -- specify folder and file to get config from.
    end,
  },
}