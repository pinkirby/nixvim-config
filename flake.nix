{
  description = "Pinkirby's Nixvim configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixvim.url = "github:nix-community/nixvim/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, nixvim, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        nixvimLib = nixvim.lib.${system};
        nixvimPkg = nixvim.legacyPackages.${system};

        nixvimModule = {
          inherit pkgs;
          module = import ./config;
        };

        nvim = nixvimPkg.makeNixvimWithModule nixvimModule;
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.lazygit
          ];
        };

        packages = {
          default = nvim;
        };

        checks = {
          default = nixvimLib.check.mkTestDerivationFromNixvimModule nixvimModule;
        };
      });
}
