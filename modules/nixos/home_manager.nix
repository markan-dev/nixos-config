{
  lib,
  inputs,
  config,
  ...
}:
let
  cfg = config.custom.homeManager;
in
{
  options.custom.homeManager = {
    enable = lib.mkEnableOption "homeManager";
  };

  imports = [
    inputs.home-manager.nixosModules.default
  ];

  config = lib.mkIf cfg.enable {
    home-manager = with builtins; {
      extraSpecialArgs = { inherit inputs; };
      useUserPackages = true;
      useGlobalPkgs = true;
      users =
        let
          mkUser = username: {
            name = username;
            value = {
              imports = [
                ../../users/${username}/home.nix
                ../home_manager
              ];
              custom = {
                inherit username;
              };
            };
          };
        in
        config.custom.users |> map mkUser |> listToAttrs;
    };
  };
}
