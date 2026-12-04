{
  description = ''
    This flake will work both as a template,
    but also to produce nix-templates, which are accessed like:
    ```shell
    #: from selfhosted git (via ssh)
    nix flake init --template ssh+git://git@723hallon/srv/git/templates#my_template
    #: from github
    nix flake init --template github:templates#my_template
    ```
  '';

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
          # ./nix/parts.nix
        ];
      };
}
