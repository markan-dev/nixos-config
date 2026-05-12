{self, ...}: {
  flake.nixosModules.niri = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.niri = {
      enable = true;
      package = pkgs'.niri;
      useNautilus = false;
    };

    environment.sessionVariables = {
      NIXOS_OZONE_WL = 1;
    };

    services.greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${lib.getExe pkgs.tuigreet} -t -r -c niri-session";
          user = "greeter";
        };
      };
    };
  };
}
