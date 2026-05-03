local M = {}

M.options = {
    db_file = "cscope.out",
    exec = "cscope",
    picker = "quickfix", -- or "telescope" if I want to be fancy later
}

local function parse_output(output)
    local results = {}
    for line in output:gmatch("[^\r\n]+") do
        -- cscope -L output format:
        -- filename function line_number text
        local file, func, line, text = line:match("^(%S+)%s+(%S+)%s+(%d+)%s+(.*)$")
        if file and line then
            table.insert(results, {
                filename = file,
                lnum = tonumber(line),
                text = string.format("[%s] %s", func, text),
            })
        end
    end
    return results
end

local type_map = {
    s = "0",
    g = "1",
    d = "2",
    c = "3",
    t = "4",
    e = "6",
    f = "7",
    i = "8",
    a = "9",
}

function M.find(type, symbol)
    if vim.fn.executable(M.options.exec) == 0 then
        vim.api.nvim_err_writeln("Cscope executable not found: " .. M.options.exec)
        return
    end

    local cmd_type = type_map[type] or type
    local db_file = M.options.db_file
    
    if vim.fn.filereadable(db_file) == 0 then
        vim.api.nvim_err_writeln("Cscope database not found: " .. db_file)
        return
    end

    local cmd = string.format("%s -dL -f %s -%s %s", M.options.exec, db_file, cmd_type, symbol)
    local handle = io.popen(cmd)
    if not handle then
        vim.api.nvim_err_writeln("Failed to execute cscope command")
        return
    end
    local output = handle:read("*a")
    handle:close()

    local results = parse_output(output)

    if #results == 0 then
        print("cscope: no matches found for symbol: " .. symbol)
        return
    end

    if #results == 1 then
        local res = results[1]
        vim.cmd("edit " .. res.filename)
        vim.api.nvim_win_set_cursor(0, { res.lnum, 0 })
    else
        if M.options.picker == "quickfix" then
            vim.fn.setqflist(results)
            vim.cmd("copen")
            
            -- Apply mapping to the quickfix buffer directly
            local qf_win = vim.fn.getqflist({ winid = 0 }).winid
            if qf_win > 0 then
                local qf_buf = vim.api.nvim_win_get_buf(qf_win)
                vim.api.nvim_buf_set_keymap(qf_buf, "n", "<CR>", "<CR>:cclose<CR>", { noremap = true, silent = true })
            end
        end
    end
end

function M.build()
    if vim.fn.executable(M.options.exec) == 0 then
        vim.api.nvim_err_writeln("Cscope executable not found: " .. M.options.exec)
        return
    end
    print("Building cscope database...")
    vim.fn.jobstart({ M.options.exec, "-Rbq" }, {
        on_exit = function(_, exit_code)
            if exit_code == 0 then
                print("Cscope database built successfully.")
            else
                vim.api.nvim_err_writeln("Failed to build cscope database.")
            end
        end,
    })
end

function M.setup(opts)
    M.options = vim.tbl_deep_extend("force", M.options, opts or {})
    
    -- Auto-load if db_file exists and is readable
    if vim.fn.filereadable(M.options.db_file) == 1 then
        -- Silently load
    end
end

return M
