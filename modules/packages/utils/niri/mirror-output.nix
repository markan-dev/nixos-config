{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.mirror-output = pkgs.writeShellApplication {
      name = "mirror-output";

      text = ''
        output=$(niri msg --json outputs |
          jq -r '.[].name' |
          select-option "Mirror")

        if [ -n "$output" ]; then
          wl-mirror "$output";
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        jq
        niri
        wl-mirror
      ];
    };
  };
}
