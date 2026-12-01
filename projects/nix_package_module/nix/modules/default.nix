{ inputs, self, ... }:
{
  flake.homeModules = {
    default = self.homeModules.???;
  };
}
