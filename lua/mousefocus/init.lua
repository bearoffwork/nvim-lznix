-- port 'mousefocus' to neovim in terminal, originally only works on gui version of neovim.

local M = {}
local H = {}

H.last_winid = nil

function M.sync_keymap()
    if vim.o.mousefocus then
        vim.keymap.set("n", "<MouseMove>", function()
            local mousepos = vim.fn.getmousepos()
            local winid = mousepos.winid
            if winid > 0 and winid ~= H.last_winid then
                if vim.api.nvim_win_is_valid(winid) then
                    vim.api.nvim_set_current_win(winid)
                    H.last_winid = winid
                end
            end
        end)
    else
        pcall(vim.keymap.del, "n", "<MouseMove>")
        H.last_winid = nil
    end
end

function M.setup()
    vim.o.mousemoveevent = true

    M.sync_keymap()

    local augroup = vim.api.nvim_create_augroup("Mousefocus", { clear = true })
    vim.api.nvim_create_autocmd("OptionSet", {
        group = augroup,
        pattern = "mousefocus",
        callback = M.sync_keymap,
    })
end

return M
