{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.play-pause-track = pkgs.writeShellApplication {
      name = "play-pause-track";

      text = ''
        status=$(query-player "play-pause" "status")
        title=$(playerctl metadata title)

        if [ "$status" = "Playing" ]; then
          show-player "$title" "   Playing"
        elif [ "$status" = "Paused" ]; then
          show-player "$title" "   Paused"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.query-player
        pkgs'.show-player
        playerctl
      ];
    };
  };
}
