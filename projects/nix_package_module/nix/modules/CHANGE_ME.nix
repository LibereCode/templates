{ inputs, self, ... }:
{
  flake.homeModules.??? = per@{
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.programs.???;
      inherit (pkgs.stdenv.hostPlatform) system;
      pkg = self.packages.${system}.???;
      inherit (lib)
        literalMD
        mkOption
        mkEnableOption
        mkIf
        types
        ;
    in
    {
      options.packages.fetchit = {
        enable = mkEnableOption "fetchit";

        package = mkOption {
          type = types.package;
          default = pkg;
          description = literalMD "`fetchit` **package** to use.";
        };

        settings = mkOption {
        };

      };

      config = mkIf cfg.enable {
      };
    };
}
