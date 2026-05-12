{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.show-progress = pkgs.writeShellApplication {
      name = "show-progress";

      text = ''
        category=$1
        label=$2
        value=$3
        icon=$(get-value-icon "$value" "''${@:4}")
        value=$(( value<1 ? 1 : value ))

        notify-send -u low -c "$category" -h string:x-dunst-stack-tag:progress \
        "$icon$label" -h int:value:"$value"
      '';

      runtimeInputs = with pkgs; [
        pkgs'.get-value-icon
        libnotify
      ];
    };
  };
}
