{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.select-option = pkgs.writeShellApplication {
      name = "select-option";

      text = ''
        fuzzel -d --placeholder "$@" || true
      '';

      runtimeInputs = [
        pkgs'.fuzzel
      ];
    };
  };
}
