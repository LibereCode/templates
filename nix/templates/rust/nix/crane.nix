{
  inputs,
  self,
  ...
}:
{
  perSystem =
    {
      config,
      pkgs,
      ...
    }:
    let
      craneLib = inputs.crane.mkLib pkgs;

      commonArgs = {
        src = craneLib.cleanCargoSource "${self}";
        strictDeps = true;

        buildInputs = [
          # Add additional build inputs here
        ]
        ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
          # Additional darwin specific inputs can be set here
          pkgs.libiconv
        ];
      };

      my-crate = craneLib.buildPackage (
        commonArgs
        // {
          cargoArtifacts = craneLib.buildDepsOnly commonArgs;

          # Additional environment variables or build phases/hooks can be set
          # here *without* rebuilding all dependency crates
          # MY_CUSTOM_VAR = "some value";
        }
      );
    in
    {
      packages = {
        inherit craneLib;
        inherit my-crate;

      };

      #: $ nix flake check
      checks = {
        inherit (config.packages) my-crate;
      };

      #: $ nix develop .
      devShells.default = config.packages.craneLib.devShell {
        #: Inherit inputs from checks.
        inherit (config) checks;

        #: Additional dev-shell environment variables can be set directly
        #MY_CUSTOM_DEVELOPMENT_VAR = "something else";

        #: Extra inputs can be added here.
        #: Default: `with pkgs; [ cargo rustc ];`
        packages = [
          #pkgs.ripgrep
        ];
      };
    };
}
