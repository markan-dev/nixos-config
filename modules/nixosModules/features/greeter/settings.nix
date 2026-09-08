{self, ...}: {
  flake.nixosModules.greeter = {
    pkgs,
    lib,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = "${lib.getExe pkgs'.tuigreet} -c ${lib.getExe' pkgs.niri "niri-session"}";
          user = "greeter";
        };
      };
    };
  };
}
