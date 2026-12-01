{ self, ... }:
{
  flake.templates = {
    default = self.templates.minimal;
    minimal = {
      path = ./minimal;
      description = "A bare-bones boilerplate repo, using flake-parts.";
    };
  };
}
