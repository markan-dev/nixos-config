{self, ...}: {
  flake.homeModules.swayidle = {
    lib,
    pkgs,
    ...
  }: {
    services.swayidle = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      lock = lib.getExe pkgs.hyprlock;
      display = status: "${lib.getExe pkgs.niri} msg action power-${status}-monitors";
      mkEvents = lib.mapAttrsToList (event: command: {inherit event command;});
    in {
      enable = true;
      timeouts = [
        {
          timeout = 295;
          command = "${lib.getExe pkgs'.show-system} 'Locking in 5 seconds'";
        }
        {
          timeout = 300;
          command = lock;
        }
        {
          timeout = 300;
          command = display "off";
          resumeCommand = display "on";
        }
        {
          timeout = 1800;
          command = "${pkgs.systemd}/bin/systemctl suspend";
        }
      ];
      events = mkEvents {
        before-sleep = "${display "off"}; ${lock}";
        after-resume = display "on";
        lock = "${display "off"}; ${lock}";
        unlock = display "on";
      };
    };
  };
}
