# cscope-nvim

A simple Neovim Cscope plugin that mimics the classic Vim Cscope and Ctags functionality.

## Features

- Supports all standard Cscope query types (`s`, `g`, `d`, `c`, `t`, `e`, `f`, `i`, `a`).
- Provides `:Cscope` and `:cs` commands.
- Auto-populates the quickfix list for multiple results.
- Jumps directly to the location if there is only one result.
- Command completion for subcommands and query types.
- Ability to build the cscope database from within Neovim.

## Installation

### Using a Plugin Manager (Recommended)

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
    "ankit/cscope-nvim",
    config = function()
        require("cscope").setup()
    end
}
```

### Manual Installation

You can use the provided installer script to symlink the plugin into your Neovim pack path:

```bash
chmod +x install.sh
./install.sh
```

Then add this to your `init.lua`:

```lua
require("cscope").setup()
```

### Using LuaRocks

```bash
luarocks install cscope-nvim --local
```

## Commands

- `:Cscope find <type> <symbol>`: Search for a symbol.
- `:cs find <type> <symbol>`: Alias for `:Cscope find`.
- `:cs build`: Build the cscope database (`cscope -Rbq`).
- `:cs add <file>`: Set the cscope database file.
- `:cs help`: Show help.

### Query Types

| Type | Description |
| --- | --- |
| `s` | Find this C symbol |
| `g` | Find this definition |
| `d` | Find functions called by this function |
| `c` | Find functions calling this function |
| `t` | Find this text string |
| `e` | Find this egrep pattern |
| `f` | Find this file |
| `i` | Find files #including this file |
| `a` | Find places where this symbol is assigned a value |

## Key Mappings

You can add these to your `init.lua` to mimic traditional Vim mappings:

```lua
local function map(mode, lhs, rhs, opts)
    opts = opts or {}
    opts.silent = true
    vim.keymap.set(mode, lhs, rhs, opts)
end

map("n", "<C-\\>s", ":Cscope find s <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>g", ":Cscope find g <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>c", ":Cscope find c <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>t", ":Cscope find t <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>e", ":Cscope find e <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>f", ":Cscope find f <C-R>=expand('<cfile>')<CR><CR>")
map("n", "<C-\\>i", ":Cscope find i <C-R>=expand('<cfile>')<CR><CR>")
map("n", "<C-\\>d", ":Cscope find d <C-R>=expand('<cword>')<CR><CR>")
map("n", "<C-\\>a", ":Cscope find a <C-R>=expand('<cword>')<CR><CR>")
```

## License

MIT
