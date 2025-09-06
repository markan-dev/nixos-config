{
  description = "nixos-config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nix-colors.url = "github:misterio77/nix-colors";
    flake-utils.url = "github:numtide/flake-utils";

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

  outputs = {nixpkgs, ...} @ inputs:
    with builtins; let
      systems = [
        "x86_64-linux"
      ];

      getDirNames = dir:
        dir
        |> readDir
        |> nixpkgs.lib.filterAttrs (_: type: type == "directory")
        |> attrNames;

      mkDiskoConfig = name: {
        inherit name;
        value = import ./disko/${name}/disko_config.nix;
      };

      mkSystemConfig = name: {
        inherit name;
        value = nixpkgs.lib.nixosSystem {
          specialArgs = {inherit inputs;};
          modules = [
            ./modules/nixos
            ./hosts/${name}/configuration.nix
            {custom.hostName = name;}
          ];
        };
      };
    in {
      nixosConfigurations =
        ./hosts
        |> getDirNames
        |> map mkSystemConfig
        |> listToAttrs;

      diskoConfigurations =
        ./disko
        |> getDirNames
        |> map mkDiskoConfig
        |> listToAttrs;

      devShells = nixpkgs.lib.genAttrs systems (
        system: let
          pkgs = nixpkgs.legacyPackages.${system};
        in {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              alejandra
              lua-language-server
              nil
              nixd
            ];
          };
        }
      );
    };
}
