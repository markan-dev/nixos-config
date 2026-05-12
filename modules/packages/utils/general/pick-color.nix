{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.pick-color = pkgs.writeShellApplication {
      name = "pick-color";

      text = ''
        pick=$(flock --nonblock /tmp/pick-color.lock -c hyprpicker)
        color=$(echo "$pick" | grep "^#")

        if [ "$color" ]; then
          show "Color saved" "<b><span foreground='$color'>$color</span></b> copied to the clipboard"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.hyprpicker
        pkgs'.show
        flock
      ];
    };
  };
}
