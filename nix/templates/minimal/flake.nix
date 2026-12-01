{
  description = "A bare-bones boilerplate repo, using flake-parts.";

  inputs = {
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; # unstable
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05"; # latest stable
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake
      {
        inherit inputs;
      }
      {
        imports = [
          ./nix/parts.nix
        ];
      };
}
