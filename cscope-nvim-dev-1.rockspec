package = "cscope-nvim"
version = "dev-1"
source = {
   url = "git+https://github.com/ankit/cscope-nvim.git"
}
description = {
   summary = "A simple Neovim Cscope plugin mimicking classic Vim functionality.",
   detailed = [[
      cscope-nvim provides a seamless Cscope integration for Neovim, 
      offering standard query types, quickfix list integration with auto-close, 
      and database building capabilities.
   ]],
   homepage = "https://github.com/ankit/cscope-nvim",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["cscope.init"] = "lua/cscope/init.lua"
   },
   copy_directories = { "plugin" }
}
