{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.handlr-regex = pkgs.writeShellApplication {
      name = "xdg-open";

      text = ''
        handlr open -s "select-option Open" -e true "$@"
      '';

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        handlr-regex
      ];
    };
  };
}
