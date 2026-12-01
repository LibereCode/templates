local fd = assert(io.popen("hostname"))
local hostname = fd:read("*l") ---@type string
fd:close()

local fd = assert(io.popen("devenv lsp --print-config", "r"))
local r = fd:read("*a") ---@type string
local config_raw = r:gsub("\\n%s*", " ")
-- print(r_fmt)
fd:close()

local r_json = vim.json.decode(config_raw) ---@type table
local nixpkgs = r_json.nixd.nixpkgs.expr ---@type string
local devenv = r_json.nixd.options.devenv.expr ---@type string

local new_tbl = {
    nixd = {
        nixpkgs = { expr = nixpkgs },
        options = { devenv = { expr = devenv } },
    },
}
local settings = {
    nixd = {
        -- nixpkgs = { expr = "import <nixpkgs> { }" },
        nixpkgs = { expr = nixpkgs },
        options = {
            devenv = { expr = devenv },
            -- nixos = {
            --     expr = "(builtins.getFlake (toString ./.)).nixosConfigurations." .. hostname .. ".options",
            -- },
            -- home_manager = {
            --     expr = "(builtins.getFlake (toString ./.)).nixosConfigurations."
            --         .. hostname
            --         .. ".options.home-manager.users.type.getSubOptions []",
            -- },
            -- -- XXX How the fuck do I get these working?
            -- ["flake-parts"] = {
            --     expr = "(builtins.getFlake (toString ./.)).debug.options",
            -- },
            -- ["flake-parts2"] = {
            --     expr = "(builtins.getFlake (toString ./.)).currentSystem.options",
            -- },
        },
    },
}

-- -------------------------------------

vim.lsp.config("nixd", {
    settings = settings,
})

vim.lsp.enable({ "nixd" })
