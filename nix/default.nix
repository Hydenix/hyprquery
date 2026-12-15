{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hyprquery;
      hyprquery = self.modules.homeManager.hyprquery;
    };

    # Use it as `package = pkgs.hyprquery` once the overlay is applied.
    overlays.default = final: _prev: {
      hyprquery = final.callPackage ./hyprquery/_package.nix { src = inputs.src-hyprquery; };
    };
  };
}