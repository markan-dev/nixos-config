{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    get-value-icon = lib.getExe pkgs'.get-value-icon;
    notify = lib.getExe pkgs'.notify;
    pactl = lib.getExe' pkgs.pulseaudio "pactl";
    wpctl = lib.getExe' pkgs.wireplumber "wpctl";
  in {
    packages.audio-utils = pkgs.writers.writeNuBin "audio-utils" ''
      def main [] {}

      def "main change" [by: int] {
        let value = get-volume
        | into int
        | ($in + $by) / $by
        | math round
        | $in * $by
        | [$in 0]
        | math max
        | [$in 100]
        | math min

        ${wpctl} set-volume @DEFAULT_AUDIO_SINK@ $"($value)%"

        let icon = ${get-value-icon} $value "   " "    " "      "

        (
          ${notify}
          --category audio
          --tag osd
          --value $value
          $"($icon)($value)%"
        )
      }

      def "main toggle-mute" [] {
        ${pactl} set-sink-mute @DEFAULT_SINK@ toggle

        let muted = ${pactl} get-sink-mute @DEFAULT_SINK@
        | parse 'Mute: {muted}'
        | get 0.muted

        let value = get-volume

        let summary = if $muted == yes {
          "      Muted"
        } else {
          let icon = ${get-value-icon} $value "   " "    " "      "
          $"($icon)($value)%"
        }

        (
          ${notify}
          --category audio
          --tag osd
          --value $value
          $summary
        )
      }

      def get-volume [] {
        ${wpctl} get-volume @DEFAULT_AUDIO_SINK@
        | parse --regex 'Volume: (?P<vol>[\d.]+)'
        | get 0.vol
        | into float
        | $in * 100
        | math floor
      }
    '';
  };
}
