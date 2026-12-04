---@brief
---
--- https://github.com/nix-community/nixd
---
--- Nix language server, based on nix libraries.
---
--- If you are using Nix with Flakes support, run `nix profile install github:nix-community/nixd` to install.
--- Check the repository README for more information.
---
--- [See original version's src here](https://github.com/neovim/nvim-lspconfig/blob/master/lsp/nixd.lua)

---@param cmd string
---@return string|nil
local function iopopen_val(cmd)
    local cmd_res = io.popen(cmd)
    local cmd_res_read = cmd_res:read("l")
    cmd_res:close()
    -- print("<" .. cmd_res_read .. ">")
    return cmd_res_read
end
local host = iopopen_val("hostname")
-- local user = iopopen_val("whoami")

---@type vim.lsp.Config
return {
    cmd = { "nixd" },
    filetypes = { "nix" },
    root_markers = { "flake.nix", ".git" },

    -- added by me
    -- Following this example from nixd (Neovim section):
    -- <https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md#where-to-place-the-configuration>
    -- TEST:
    settings = {
        nixd = {
            nixpkgs = { expr = "import <nixpkgs> { }" },
            formatting = { command = { "nixfmt" } },
            -- TODO: replace <hostname> and <user>
            -- Have to do it in nix config, prefer homeConfig
            options = {
                nixos = {
                    -- expr = "(builtins.getFlake (toString ./.)).nixosConfigurations.<hostname>.options",
                    expr = host and "(builtins.getFlake (toString ./.)).nixosConfigurations." .. host .. ".options",
                },
                -- home_manager = {
                --     expr = '(builtins.getFlake (toString ./.)).homeConfigurations."<username>@<hostname>".options',
                -- },
            },
        },
    },
}
