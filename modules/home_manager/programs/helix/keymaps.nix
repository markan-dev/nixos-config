{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  programs.helix.settings.keys = lib.mkIf cfg.enable {
    normal = {
      space.e = [
        ":sh rm -f /tmp/unique-file-h21a434"
        '':insert-output ${lib.getExe pkgs.yazi} "%{buffer_name}" --chooser-file=/tmp/unique-file-h21a434''
        ":sh printf '\x1b[?1049h\x1b[?2004h' > /dev/tty"
        ":open %sh{cat /tmp/unique-file-h21a434}"
        ":redraw"
        ":reload-all"
      ];
      C-h = ":reset-diff-change";
      C-r = [
        ":write-all"
        ":insert-output ${lib.getExe pkgs.scooter} --no-stdin > /dev/tty"
        ":redraw"
        ":reload-all"
      ];
      C-g = [
        ":write-all"
        ":insert-output ${lib.getExe pkgs.lazygit} > /dev/tty"
        ":redraw"
        ":reload-all"
      ];
    };
  };
}
