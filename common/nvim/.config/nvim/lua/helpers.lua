local M = {}

--- @param text string
function output_at_cursor(text)
    local win = vim.api.nvim_get_current_win()
    local cursor = vim.api.nvim_win_get_cursor(win)
    local row = cursor[1] - 1
    local col = cursor[2]
    vim.api.nvim_buf_set_text(0, row, col, row, col, { text })
end

--- Generates a UUID and copies it to the local buffer clipboard
function M.generate_uuid()
    local seed={'e','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'}
    local tb={}
    for _=1,32 do
        table.insert(tb,seed[math.random(1,16)])
    end
    local sid=table.concat(tb)
    local uuid = string.format('%s%s%s%s%s',
        string.sub(sid,1,8),
        string.sub(sid,9,12),
        string.sub(sid,13,16),
        string.sub(sid,17,20),
        string.sub(sid,21,32))

    vim.fn.setreg('', uuid) -- Copy to nvim default unnamed register
end

function M.help()
    print([[
Lua helper functions.

Usage:
    generate_uuid()
        Generates a UUID and copys it to clipboard.
    ]])
end

return M
