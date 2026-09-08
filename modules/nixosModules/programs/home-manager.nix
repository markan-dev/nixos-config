{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.default
    ];

    config = {
      home-manager = {
        useUserPackages = true;
        useGlobalPkgs = true;
        users.maro = self.homeModules.maroUser;
      };
      environment.pathsToLink = [
        "/share/applications"
        "/share/xdg-desktop-portal"
      ];
    };
  };
}
