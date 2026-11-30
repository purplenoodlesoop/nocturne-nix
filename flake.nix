{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    core-flake = {
      url = "github:purplenoodlesoop/core-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nocturne-src = {
      url = "github:purplenoodlesoop/nocturne/9c16c09976550c4dd607295c55cda29774ec8134";
      flake = false;
    };

    water-ui-src = {
      url = "github:ryceg/water-ui/8acf0dd2dc9a521bc571bada8f5c00880fb76a70";
      flake = false;
    };
  };

  outputs =
    {
      core-flake,
      nocturne-src,
      water-ui-src,
      ...
    }:
    with core-flake;
    lib.evalFlake {
      specialArgs = { inherit nocturne-src water-ui-src; };

      config.allowUnfreePredicate = pkg: builtins.elem (pkg.pname or "") [ "water-ui-wasm" ];

      perSystem.imports = with nixosModules; [
        tasks
        ./nix/checks.nix
        ./nix/packages.nix
        ./nix/tasks.nix
      ];

      topLevel.nixosModules = rec {
        nocturne = import ./nixos/module.nix;
        default = nocturne;
      };
    };
}
