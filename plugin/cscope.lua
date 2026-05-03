local cscope = require("cscope")

vim.api.nvim_create_user_command("Cscope", function(opts)
    local args = vim.split(opts.args, "%s+")
    local subcommand = args[1]

    if subcommand == "find" then
        local type = args[2]
        local symbol = args[3]
        if not type or not symbol then
            vim.api.nvim_err_writeln("Usage: Cscope find <type> <symbol>")
            return
        end
        cscope.find(type, symbol)
    elseif subcommand == "add" then
        local db_file = args[2] or "cscope.out"
        cscope.setup({ db_file = db_file })
        print("Cscope database set to: " .. db_file)
    elseif subcommand == "build" then
        cscope.build()
    elseif subcommand == "help" then
        print("Cscope commands:")
        print("  find s|g|d|c|t|e|f|i|a <symbol>")
        print("  add <file>")
        print("  build")
    else
        vim.api.nvim_err_writeln("Unknown Cscope subcommand: " .. (subcommand or ""))
    end
end, {
    nargs = "*",
    complete = function(ArgLead, CmdLine, CursorPos)
        local subcommands = { "find", "add", "build", "help" }
        local find_types = { "s", "g", "d", "c", "t", "e", "f", "i", "a" }
        
        local args = vim.split(CmdLine, "%s+")
        if #args == 2 then
            return vim.tbl_filter(function(s) return s:match("^" .. ArgLead) end, subcommands)
        elseif #args == 3 and args[2] == "find" then
            return vim.tbl_filter(function(s) return s:match("^" .. ArgLead) end, find_types)
        end
    end,
})

-- Alias Cs to Cscope
vim.api.nvim_create_user_command("Cs", function(opts)
    vim.cmd("Cscope " .. opts.args)
end, {
    nargs = "*",
    complete = function(ArgLead, CmdLine, CursorPos)
        -- We can just reuse the completion logic if we want, but for an alias it's tricky.
        -- For now, let's just make it a simple alias.
    end,
})

-- Or use cabbrev to allow typing 'cs'
vim.cmd("cabbrev cs Cscope")

-- Default mappings (mirroring Vim's traditional ones if desired)
-- Users usually map these themselves, but we can provide a helper or just comment them.
-- nnoremap <C-\>s :Cscope find s <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>g :Cscope find g <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>c :Cscope find c <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>t :Cscope find t <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>e :Cscope find e <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>f :Cscope find f <C-R>=expand("<cfile>")<CR><CR>
-- nnoremap <C-\>i :Cscope find i <C-R>=expand("<cfile>")<CR><CR>
-- nnoremap <C-\>d :Cscope find d <C-R>=expand("<cword>")<CR><CR>
-- nnoremap <C-\>a :Cscope find a <C-R>=expand("<cword>")<CR><CR>
