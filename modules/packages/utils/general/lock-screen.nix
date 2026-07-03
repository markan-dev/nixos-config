{
  perSystem = {pkgs, ...}: {
    packages.lock-screen = pkgs.writeShellApplication {
      name = "lock-screen";

      text = ''
        hyprlock &
        niri msg action power-off-monitors
      '';

      runtimeInputs = with pkgs; [
        hyprlock
        niri
      ];
    };
  };
}
