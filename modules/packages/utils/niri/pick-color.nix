{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.pick-color = pkgs.writeShellApplication {
      name = "pick-color";

      text = ''
        color=$(niri msg pick-color | awk '/Hex:/ {print $2}')

        if [ -n "$color" ]; then
          echo -n "$color" | wl-copy
          show "Color saved" "<b><span foreground='$color'>$color</span></b> copied to the clipboard"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show
        niri
        wl-clipboard
      ];
    };
  };
}
