{
  self,
  inputs,
  ...
}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    lock = lib.getExe pkgs'.lock-screen;
    powerOnMonitors = "${lib.getExe pkgs.niri} msg action power-on-monitors";
  in {
    packages.swayidle = inputs.wrapper-modules.wrappers.swayidle.wrap {
      inherit pkgs;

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
          timeout = 1800;
          command = "${lib.getExe' pkgs.systemd "systemctl"} suspend";
        }
      ];

      events = {
        after-resume = powerOnMonitors;
        before-sleep = lock;
        inherit lock;
        unlock = powerOnMonitors;
      };
    };
  };
}
