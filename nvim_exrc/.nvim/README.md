# NVIM_EXRC

## LSP

Either put lsp-definition in `./lsp/*.lua`

... or my preferred(?):

in `./plugin/*.lua`:
```lua ./plugin/nixd.lua
local lsp = "nixd"
local lsp_check = vim.fn.executable(lsp) == 1

if lsp_check then
    vim.lsp.config("nixd", {
        -- required:
        cmd = { "nixd" },
        filetypes = { "nix" },
        root_markers = { "flake.nix", ".git" },

        -- nixd specific:
        -- <https://github.com/neovim/nvim-lspconfig/blob/master/lsp/nixd.lua>
        settings = {
            nixd = {
                nixpkgs = { expr = "import <nixpkgs> {}" },
                formatting = { command = { "nixfmt" } },
            },
            options = { 
                ---TODO:
                -- ["flake-parts"] = { }
            },
        },
    })
end
```

