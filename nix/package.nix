{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hyprquery = build pkgs;
        default = self'.packages.hyprquery;
      };
      checks.hyprquery = self'.packages.hyprquery;
    };

  # For consumers that want hyprquery built with their own nixpkgs.
  # `hyq` is the name hydenix uses.
  flake.overlays.default = final: _prev: rec {
    hyprquery = build final;
    hyq = hyprquery;
  };
}
