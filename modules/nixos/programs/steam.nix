{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.steam;
in {
  options.custom.programs.steam = {
    enable = lib.mkEnableOption "steam";
  };

  config = let
    gs = lib.getExe (
      pkgs.writeShellApplication {
        name = "gs";
        text = ''
          set -xeuo pipefail

          gamescopeArgs=(
              --adaptive-sync
              --hdr-enabled
              --mangoapp
              --rt
              --steam
          )
          steamArgs=(
              -pipewire-dmabuf
              -tenfoot
          )
          mangoConfig=(
              cpu_temp
              gpu_temp
              ram
              vram
          )
          mangoVars=(
              MANGOHUD=1
              MANGOHUD_CONFIG="$(IFS=,; echo "''${mangoConfig[*]}")"
          )

          export "''${mangoVars[@]}"
          exec gamescope "''${gamescopeArgs[@]}" -- steam "''${steamArgs[@]}"
        '';
      }
    );
  in
    lib.mkIf cfg.enable {
      custom.unfreePackages = [
        "steam"
        "steam-original"
        "steam-unwrapped"
        "steam-run"
      ];

      boot.kernelPackages = pkgs.linuxPackages;
      programs = {
        gamescope = {
          enable = true;
          capSysNice = true;
        };
        steam = {
          enable = true;
          gamescopeSession.enable = true;
        };
      };
      hardware.xone.enable = true;
      services.getty.autologinUser = "your_user";
      environment = {
        systemPackages = pkgs.mangohud;
        loginShellInit = ''
          [[ "$(tty)" = "/dev/tty2" ]] && ${gs}
        '';
      };
    };
}
