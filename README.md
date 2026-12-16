<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hyprquery&amp;subtitle=query+Hyprland+config+values&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hyprquery"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hyprquery/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hyprquery/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hyprquery/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hyprquery/blob/HEAD/LICENSE"><img alt="License" src="https://shieldcn.dev/github/Hydenix/hyprquery/license.svg" /></a>
  <a href="https://github.com/Hydenix/hyprquery/actions/workflows/build.yml"><img alt="CI status" src="https://github.com/Hydenix/hyprquery/actions/workflows/build.yml/badge.svg" /></a>
</p>

## Overview

Nix packaging of [HyDE-Project/hyprquery](https://github.com/HyDE-Project/hyprquery), a utility for querying Hyprland configuration values. The source is not copied here: it is downloaded at the revision pinned in `.tack/pins.lock.json`.

- 🔍 Installs the `hyq` command
- ❄️ Built against system hyprlang
- 🧩 NixOS and Home Manager modules

## Usage

```sh
nix build github:Hydenix/hyprquery   # try it, result appears in ./result
```

### With flakes (`flake.lock`)

No tack needed:

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyprquery.url = "github:Hydenix/hyprquery";
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hyprquery   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hyprquery]
url = "github:Hydenix/hyprquery"
```

```sh
tack update hyprquery
```

### Enable it

```nix
# configuration.nix (Home Manager: use hyprquery.homeModules.default)
{ inputs, ... }:
{
  imports = [ inputs.hyprquery.nixosModules.default ];
  programs.hyprquery.enable = true;
}
```

The overlay adds both `pkgs.hyprquery` and `pkgs.hyq`.

## Outputs

| Output | Provides |
| --- | --- |
| `packages.<system>.default` | the package |
| `overlays.default` | build it with your own nixpkgs |
| `nixosModules.default`, `homeModules.default` | `programs.hyprquery.enable` |

There are no flake inputs, so `follows` doesn't work on this repo. Use `overlays.default` to build with your own nixpkgs.

## Development

```sh
nix build              # build into ./result
nix develop            # dev shell (or `direnv allow`)
tack update src        # move to HyDE's newest commit, then commit the lock
```

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

## License

The packaging in this repo is under LGPL-3.0, see [LICENSE](./LICENSE). Upstream's own license applies to its source.

<p align="center">
  <a href="https://github.com/Hydenix/hyprquery/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hyprquery.svg?mode=dark" /></a>
</p>
