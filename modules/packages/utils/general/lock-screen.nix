{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.lock-screen = pkgs.writeShellApplication {
      name = "lock-screen";

      text = ''
        hyprlock &
        niri msg action power-off-monitors
      '';

      runtimeInputs = with pkgs; [
        pkgs'.hyprlock
        niri
      ];
    };
  };
}
