{
  perSystem = {pkgs, ...}: {
    packages.get-value-icon = pkgs.writers.writeNuBin "get-value-icon" ''
      def main [value: int, ...icons: string] {
        let icon_count = $icons | length

        let index = $value * $icon_count // 100
        | [$in ($icon_count - 1)]
        | math min

        $icons | get $index
      }
    '';
  };
}
