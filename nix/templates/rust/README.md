# rust template

A rust template, with cargo and devenv.
Also uses [crane](https://github.com/ipetkov/crane/tree/master) as primary `nix build` method.

- Basics
  - [nix flake](./flake.nix)
  - [nix parts file](./nix/parts.nix)
  - [Readme](./README.md)
  - [License (EUPL-12)](./LICENSE)
  - [Gitignore](./.gitignore)
- Devenv
  - [devenv config](./devenv.nix)
  - [devenv lock](./devenv.yaml)
- Neovim
  - [exrc](./.nvim.lua)
  - [runtime directory](./.nvim)
- Rust
  - [Cargo config](./Cargo.toml)
  - [crane](./nix/crane.nix)
- [vibe-coders: Fuck off](./AGENTS.md)

## setup

```sh
nix flake init --template templates#rust

devenv init
# edit devenv

devenv inputs add git-hooks github:cachix/git-hooks.nix
devenv inputs add treefmt-nix github:numtide/treefmt-nix

devenv allow
z - ; z -

cargo init
```

## TODO

Change name in these files:

- [ ] [README](./README.md)
- [ ] [Cargo](./Cargo.toml)
- [ ] [nix package](./nix/package.nix)

## LICENSE

Copyleft (🄯) 2026 LibereCode. All Rights Reserved.
Licensed under the **EUPL-1.2**. See [the LICENSE](./LICENSE) for details.
