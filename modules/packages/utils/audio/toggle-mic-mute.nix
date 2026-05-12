{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.toggle-mic-mute = pkgs.writeShellApplication {
      name = "toggle-mic-mute";

      text = ''
        pactl set-source-mute @DEFAULT_SOURCE@ toggle

        muted=$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')
        value=$(get-volume @DEFAULT_AUDIO_SOURCE@)

        if [ "$muted" = "yes" ]; then
          show-progress "audio" "" "$value" "      Muted"
        else
          show-progress "audio" "$value%" "$value" "   "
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
