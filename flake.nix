{
  description = "Sparrow Wallet flake with optional latest build";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      # helper function: generate attributes for all systems
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system:
          f system
        );
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          sparrow = pkgs.callPackage ./package.nix { };
        in
        {
          # optional default
          default = sparrow;
        }
      );
    };
}
