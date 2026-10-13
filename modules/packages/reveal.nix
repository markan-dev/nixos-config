{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    ghostty = lib.getExe pkgs.ghostty;
  in {
    packages.reveal = pkgs.writers.writeNuBin "reveal" ''
      def main [target: string] {
        let type = $target | path type

        let dir = match $type {
          dir => $target
          _ => ($target | path dirname)
        }

        ${ghostty} --working-directory=($dir)
      }
    '';
  };
}
