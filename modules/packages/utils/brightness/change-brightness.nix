{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.change-brightness = pkgs.writeShellApplication {
      name = "change-brightness";

      text = ''
        by=$1
        cur_value=$(brightnessctl g)
        max_value=$(brightnessctl m)

        value=$(( (cur_value * 100 / max_value + by) / by * by ))
        value=$(( value<1 ? 1 : (value>100 ? 100 : value) ))

        brightnessctl s "$value%"

        show-progress "brightness" "    $value%" "$value" "" "" "" "" ""
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show-progress
        brightnessctl
      ];
    };
  };
}
