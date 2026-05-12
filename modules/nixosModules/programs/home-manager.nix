{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.home-manager = {lib, ...}: {
    options.prefs = {
      home-manager.commonModules = lib.mkOption {default = [];};
    };

    imports = [
      inputs.home-manager.nixosModules.default
    ];

    config = {
      home-manager = {
        useUserPackages = true;
        useGlobalPkgs = true;
        users = {
          maro = self.homeModules.maroUser;
        };
      };
    };
  };
}
