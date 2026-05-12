{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.next-track = pkgs.writeShellApplication {
      name = "next-track";

      text = ''
        title=$(query-player "next" "metadata title")

        if [ "$title" ]; then
          show-player "     Next" "$title"
        fi
      '';

      runtimeInputs = [
        pkgs'.query-player
        pkgs'.show-player
      ];
    };
  };
}
