{ ... }:
{

  perSystem = { pkgs, self', ... }: {
    packages = {
      inherit (pkgs) hello;
      default = self'.packages.hello;
    };
  };
}
