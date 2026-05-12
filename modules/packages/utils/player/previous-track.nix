{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.previous-track = pkgs.writeShellApplication {
      name = "previous-track";

      text = ''
        title=$(query-player "previous" "metadata title")

        if [ "$title" ]; then
          show-player "$title" "     Previous"
        fi
      '';

      runtimeInputs = [
        pkgs'.query-player
        pkgs'.show-player
      ];
    };
  };
}
