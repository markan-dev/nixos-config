{self, ...}: {
  flake.nixosModules.greeter = {
    config,
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    options.prefs.greeter = {
      defaultSession = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.greeter;
    in {
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings = {
          default_session = {
            command = "${lib.getExe pkgs'.tuigreet} -c ${cfg.defaultSession}";
            user = "greeter";
          };
        };
      };
    };
  };
}
