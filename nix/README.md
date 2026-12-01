# Nix

## Templates

Templates found in [templates](./templates) are meant to be used with `nix-flake-init-template`:

### Usage

Examples how to access these (nix) templates.

```sh
#: Using self-hosted git (with ssh)
nix flake init --template git+ssh://git@723hallon:/srv/git/templates#some_template
#: Using github
nix flake init --template github:LibereCode/templates#some_template
```

Can also print available templates (and other outputs) through:

```sh
#: all outputs and reset fetch
nix flake show github:LibereCode/templates --refresh
#: all outputs in ugly json (`--pretty` is default)
nix flake show github:LibereCode/templates --json --no-pretty

#: For more info:
tldr nix-flake-show
```
