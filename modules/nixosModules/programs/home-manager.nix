{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.home-manager = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      home-manager.commonModules = lib.mkOption {default = [];};
    };

    imports = [
      inputs.home-manager.nixosModules.default
    ];

    config = let
      mkUser = userMod: {
        imports = [userMod] ++ config.prefs.home-manager.commonModules;
      };
    in {
      home-manager = {
        useUserPackages = true;
        useGlobalPkgs = true;
        users.maro = mkUser self.homeModules.maroUser;
      };
    };
  };
}
