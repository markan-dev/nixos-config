{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.toggle-mute = pkgs.writeShellApplication {
      name = "toggle-mute";

      text = ''
        pactl set-sink-mute @DEFAULT_SINK@ toggle

        muted=$(pactl get-sink-mute @DEFAULT_SINK@ | awk '{print $2}')
        value=$(get-volume @DEFAULT_AUDIO_SINK@)

        if [ "$muted" = "yes" ]; then
          show-progress "audio" "" "$value" "      Muted"
        else
          show-progress "audio" "$value%" "$value" "   " "    " "      "
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.get-volume
        pkgs'.show-progress
        pulseaudio
      ];
    };
  };
}
