# TEMPLATE README

## ABOUT

Very basic lua project-repo.

## setup

```sh
nix flake init --template templates#rust

devenv init
# edit devenv

devenv inputs add treefmt-nix github:numtide/treefmt-nix
devenv inputs add git-hooks github:cachix/git-hooks.nix

devenv allow
z - ; z -

# `cargo init` or something
```

## Credits

- [bar by foo](https://github.com/foo/bar) for authoring `./bar.xyz`

## Licenses

The project is licensed under the **FooBar**-license.
See [a copy of the LICENSE](./LICENSE).

```

```
