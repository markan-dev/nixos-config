{ lib, ... }:
{
  description = "nixos config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nix-colors.url = "github:misterio77/nix-colors";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      nixosConfigurations =
        let
          mkSystem = name: {
            inherit name;
            value = nixpkgs.lib.nixosSystem {
              specialArgs = { inherit inputs; };
              modules = [
                ./modules/nixos
                ./hosts/${name}/configuration.nix
                { custom.hostName = name; }
              ];
            };
          };
          isHost = name: type: name != "common" && type == "directory";
          mkSystems = systems: systems |> lib.filterAttrs isHost |> map mkSystem |> builtins.listToAttrs;
        in
        mkSystems (./hosts |> builtins.readDir |> builtins.attrNames);
    };
}
