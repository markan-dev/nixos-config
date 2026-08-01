{
  perSystem = {pkgs, ...}: {
    packages.find-and-replace = pkgs.writeShellApplication {
      name = "find-and-replace";

      text = ''
        printf "\x1b[?2004l" > /dev/tty
        args=()
        if [[ -v 1 ]]; then
          args+=(--search-text "$1")
        fi
        scooter --no-stdin "''${args[@]}" >/dev/tty
        code=$?
        printf "\x1b[?1049h\x1b[?2004h" >/dev/tty
        exit $code
      '';

      runtimeInputs = with pkgs; [
        scooter
      ];
    };
  };
}
