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
          show-player "   Playing" "$title"
        elif [ "$status" = "Paused" ]; then
          show-player "   Paused" "$title"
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
