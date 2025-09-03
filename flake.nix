{
  description = "nixos-config";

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

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    with builtins;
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
          mkSystems = systems: systems |> map mkSystem |> listToAttrs;
          isDir = _: type: type == "directory";
        in
        mkSystems (./hosts |> readDir |> nixpkgs.lib.filterAttrs isDir |> attrNames);
    };
}
