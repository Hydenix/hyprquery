{ inputs, ... }:
{
  perSystem =
    { pkgs, system, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        # The compiler and libraries come from the package.
        inputsFrom = [ self'.packages.default ];
        packages = [
          pkgs.nixfmt-rfc-style
          inputs.nixpkgs-tools.legacyPackages.${system}.tack
        ];
      };
    };
}
