{
  description = "Audiblez: Generate audiobooks from e-books";
  # See: https://github.com/santinic/audiblez

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    # nixpkgs.url = "github:nixos/nixpkgs?ref=staging-25.11";
    utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { self, nixpkgs, utils }:

    (utils.lib.eachSystem ["x86_64-linux"] (system:

    let
      pkgs = import nixpkgs {
        inherit system;
        # overlays = [ poetry2nix.overlays.default ];
      };

    in rec {
      packages.audiblez = (import ./audiblez.nix) {
        inherit pkgs;
        inherit (pkgs) lib;
      };

      packages.default = packages.audiblez;
    }));
}
