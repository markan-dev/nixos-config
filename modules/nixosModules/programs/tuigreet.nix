{self, ...}: {
  flake.nixosModules.tuigreet = {
    lib,
    pkgs,
    ...
  }: let
    mkTheme = theme: theme |> lib.mapAttrsToList (component: color: "${component}=${color}") |> builtins.concatStringsSep ";";
  in {
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = lib.concatStringsSep " " [
            (lib.getExe pkgs.tuigreet)
            "--time"
            "--remember"
            "--asterisks"
            "--theme"
            (mkTheme {
              border = "lightblue";
              prompt = "white";
              time = "yellow";
              action = "white";
              button = "lightblue";
              container = "black";
              input = "white";
            })
          ];
          user = "greeter";
        };
      };
    };
  };
}
