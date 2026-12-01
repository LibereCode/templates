{
  self,
  ...
}:
{
  perSystem =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    {
      package = {
        #: $ nix build .
        default = config.packages.my-crate; # Crane

        #: NOTE Using default packageWrapping
        basic = pkgs.rustPlatform.buildRustPackage (finalAttrs: {
          pname = "CHANGE_ME"; # TODO:
          version = "0.1.0"; # TODO: Match {root}/Cargo.toml
          src = self;
          cargoHash = "${lib.fakeHash}";
          meta = with lib; {
            description = "This is my preferred rust-development setup."; # TODO:
            license = licenses.eupl12;
            maintainers = [ ];
          };
        });
      };
    };
}
