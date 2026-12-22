{
  description = "NixOS port of the Arch laptop. Hosts vm and laptop share every module; only hardware, disk and boot details differ.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      disko,
      lanzaboote,
      microvm,
      zen-browser,
      ...
    }:
    let
      inherit (nixpkgs) lib;
      system = "x86_64-linux";
      modulesIn = dir: lib.filter (lib.hasSuffix ".nix") (lib.filesystem.listFilesRecursive dir);
      host =
        name:
        lib.nixosSystem {
          specialArgs = {
            inherit modulesIn;
            zen = zen-browser.packages.${system}.beta;
          };
          modules = [
            disko.nixosModules.disko
            lanzaboote.nixosModules.lanzaboote
            home-manager.nixosModules.home-manager
            microvm.nixosModules.host
          ]
          ++ modulesIn ./system
          ++ modulesIn ./qubes
          ++ modulesIn ./hosts/${name};
        };
    in
    {
      nixosConfigurations = lib.mapAttrs (name: _: host name) (builtins.readDir ./hosts);
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
      checks.${system}.citations = nixpkgs.legacyPackages.${system}.runCommand "citations" { } ''
        sh ${./citations.sh} ${./README.md} ${./CITATIONS.md}
        touch $out
      '';
    };
}
