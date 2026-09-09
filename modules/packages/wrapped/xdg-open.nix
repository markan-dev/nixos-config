{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    handlr-regex = lib.getExe pkgs.handlr-regex;
    dmenu = lib.getExe pkgs'.dmenu;
  in {
    packages.xdg-open = pkgs.writers.writeNuBin "xdg-open" ''
      def main [path: string] {
        (
          ${handlr-regex} open
          --selector "${dmenu} --placeholder Open"
          --enable-selector true
          $path
        )
      }
    '';
  };
}
