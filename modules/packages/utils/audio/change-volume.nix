{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.change-volume = pkgs.writeShellApplication {
      name = "change-volume";

      text = ''
        by=$1
        cur_value=$(get-volume @DEFAULT_AUDIO_SINK@)

        value=$(( (cur_value + by) / by * by ))
        value=$(( value<0 ? 0 : (value>100 ? 100 : value) ))

        wpctl set-volume @DEFAULT_AUDIO_SINK@ "$value%"
        show-progress "audio" "$value%" "$value" "   " "    " "      "
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show-progress
        pkgs'.get-volume
        wireplumber
      ];
    };
  };
}
