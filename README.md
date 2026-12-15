# hyprquery for Nix

Nix packaging of [HyDE-Project/hyprquery](https://github.com/HyDE-Project/hyprquery).
The source code is not copied here: it is downloaded at the revision pinned in
`.tack/pins.lock.json`.

```sh
nix build              # build into ./result
nix develop            # dev shell (or `direnv allow`)
tack update src        # move to HyDE's newest commit, then commit the lock
```

It provides `packages.default`, `overlays.default`, and `programs.hyprquery.enable` through
`nixosModules.default` and `homeModules.default`.

A flake depending on this repo cannot use `follows`, because there are no flake
inputs. Use `overlays.default` to build with your own nixpkgs.
