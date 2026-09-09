{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    brightnessctl = lib.getExe pkgs.brightnessctl;
    get-value-icon = lib.getExe pkgs'.get-value-icon;
    notify = lib.getExe pkgs'.notify;
  in {
    packages.brightness-utils = pkgs.writers.writeNuBin "brightness-utils" ''
      def main [] {}

      def "main change" [by: int] {
        let cur_value = ${brightnessctl} get | into int
        let max_value = ${brightnessctl} max | into int

        print $by

        let value = ($cur_value * 101 // $max_value + $by) / $by
        | math round
        | $in * $by
        | [$in 1]
        | math max
        | [$in 100]
        | math min

        ${brightnessctl} set $"($value)%"

        let icon = ${get-value-icon} $value "" "" "" "" ""

        (
          ${notify}
          --category brightness
          --tag osd
          --value $value
          $"($icon)    ($value)%"
        )
      }
    '';
  };
}
