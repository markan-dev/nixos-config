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

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {nixpkgs, ...} @ inputs:
    with builtins; let
      systems = [
        "x86_64-linux"
      ];

      mkSystem = name: {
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
        |> readDir
        |> nixpkgs.lib.filterAttrs (_: type: type == "directory")
        |> attrNames
        |> map mkSystem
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
