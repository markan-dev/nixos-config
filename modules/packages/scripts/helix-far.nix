{
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    scooter = lib.getExe pkgs.scooter;
  in {
    packages.helix-far = pkgs.writers.writeNuBin "helix-far" ''
      def main [search_text?: string] {
        printf "\x1b[?2004l" o> /dev/tty

        let args = if ($search_text | is-not-empty) {
          [--search-text $search_text]
        } else {
          []
        }

        ${scooter} --no-stdin ...$args
        let code = $env.LAST_EXIT_CODE | into int

        printf "\x1b[?1049h\x1b[?2004h" o> /dev/tty
        exit $code
      }
    '';
  };
}
