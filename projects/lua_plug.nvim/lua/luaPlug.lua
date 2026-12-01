---@class M

local M = {}
M.__index = M

M.new = function()
    local self = setmetatable({}, M)
    self.state = {
        buf = -1,
        win = -1,
    }
    return self
end

---@param world string
function M:hello(world)
    print("Hello, " .. world .. "!")
end

M.setup = function()
    local instance = M.new()
    local function hello()
        instance:hello("string")
    end
    vim.api.nvim_create_user_command("LuaPlugName", hello, {})
end

return M -- DO NOT FORGET
