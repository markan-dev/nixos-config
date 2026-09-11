{self, ...}: {
  flake.nixosModules.greeter = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = "${lib.getExe pkgs'.tuigreet}";
          user = "greeter";
        };
      };
    };
  };
}
