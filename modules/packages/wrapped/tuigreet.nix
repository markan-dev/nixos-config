{inputs, ...}: {
  perSystem = {
    pkgs,
    lib,
    ...
  }: let
    mkTheme = theme:
      theme
      |> lib.mapAttrsToList (component: color: "${component}=${color}")
      |> builtins.concatStringsSep ";";
  in {
    packages.tuigreet = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.tuigreet;

      addFlag = [
        "--time"
        "--remember"
        "--asterisks"
      ];

      flags = {
        "--theme" = mkTheme {
          border = "lightblue";
          text = "white";
          prompt = "lightblue";
          time = "lightcyan";
          action = "lightcyan";
          button = "lightblue";
          container = "black";
          input = "white";
        };
      };
    };
  };
}
