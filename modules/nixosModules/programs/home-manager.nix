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
    imports = [
      inputs.home-manager.nixosModules.default
    ];

    options.prefs.home-manager = {
      users = lib.mkOption {};
      sharedModules = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.home-manager;

      mkUsers = lib.mapAttrs (_: module: {
        imports = cfg.sharedModules ++ [module];
      });
    in {
      home-manager = {
        useUserPackages = true;
        useGlobalPkgs = true;
        users = mkUsers cfg.users;
      };
    };
  };
}
