
{
  description = "A collection of apps I want to run on NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let 
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
    in
    {
      packages.x86_64-linux = {
        helium = pkgs.callPackage ./packages/helium/default.nix {};
        lightcraft = pkgs.callPackage ./packages/artcraft/lightcraft/default.nix {};
        pdfcraft = pkgs.callPackage ./packages/artcraft/pdfcraft/default.nix {};
        moonfin = pkgs.callPackage ./packages/moonfin/default.nix {};
      };
    };
}
