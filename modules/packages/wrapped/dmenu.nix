{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    fuzzel = lib.getExe pkgs.fuzzel;
  in {
    packages.dmenu = pkgs.writers.writeNuBin "dmenu" ''
      def main [
        --placeholder: string,
        --index,
      ] {
        let args = if $index { [--index] } else { [] }
        ${fuzzel} --dmenu --placeholder $placeholder ...$args
        | complete
        | $in.stdout
        | str trim
      }
    '';
  };
}
