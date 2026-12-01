{ self, ... }:
{
  flake.templates = {
    default = self.templates.devenv;

    minimal = {
      path = ./minimal;
      description = "A bare-bones boilerplate repo, using flake-parts.";
    };

    devenv = {
      path = ./devenv;
      description = "Like `templates.minimal`, but with **devenv.nix**.";
    };

    rust = {
      path = ./rust;
      description = "Like `templates.minimal`, but with **devenv.nix**.";
    };
  };
}
