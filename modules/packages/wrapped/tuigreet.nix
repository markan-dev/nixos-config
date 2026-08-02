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
      package = pkgs.tuigreet.overrideAttrs (
        finalAttrs: prevAttrs: {
          version = "0.10.2";

          src = pkgs.fetchFromGitHub {
            inherit (prevAttrs.src) repo;
            owner = "NotAShelf";
            tag = finalAttrs.version;
            hash = "sha256-jeelrp9r/V8540qKoCofD8wz/w/qBcubs72HkremhME=";
          };

          cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) src;
            hash = "sha256-B5Qxwv8jdpGJwXTEm5c12kvb6fri7H1AL2w640xQXVQ=";
          };
        }
      );

      addFlag = [
        "--time"
        "--remember"
        "--asterisks"
      ];

      flags = {
        "--theme" = mkTheme {
          border = "lightblue";
          text = "white";
          prompt = "lightcyan";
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
