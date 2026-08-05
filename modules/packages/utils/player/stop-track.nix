{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.stop-track = pkgs.writeShellApplication {
      name = "stop-track";

      text = ''
        status=$(playerctl status)

        [ "$status" = "Playing" ] || return
        playerctl stop
        show-player "   Stopped" ""
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show-player
        playerctl
      ];
    };
  };
}
