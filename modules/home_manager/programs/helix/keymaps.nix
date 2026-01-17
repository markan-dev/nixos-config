{
  lib,
  config,
  pkgs,
  ...
}:
with builtins; let
  cfg = config.custom.programs.helix;
  mkOpener = commands:
    concatLists [
      [":write-all"]
      commands
      [
        ":redraw"
        ":reload-all"
        ":set mouse false"
        ":set mouse true"
      ]
    ];
in {
  programs.helix.settings.keys = lib.mkIf cfg.enable {
    normal = {
      space = {
        e = mkOpener [
          ":sh rm -f /tmp/unique-file-h21a434"
          '':insert-output ${lib.getExe pkgs.yazi} "%{buffer_name}" --chooser-file=/tmp/unique-file-h21a434''
          ":sh printf '\x1b[?1049h\x1b[?2004h' > /dev/tty"
          ":open %sh{cat /tmp/unique-file-h21a434}"
        ];
        E = mkOpener [
          ":sh rm -f /tmp/unique-file-h21a434"
          '':insert-output ${lib.getExe pkgs.yazi} --chooser-file=/tmp/unique-file-h21a434''
          ":sh printf '\x1b[?1049h\x1b[?2004h' > /dev/tty"
          ":open %sh{cat /tmp/unique-file-h21a434}"
        ];
        q = ":buffer-close-others";
      };
      G = "goto_file_end";
      C-h = ":reset-diff-change";
      C-q = ":buffer-close";
      C-r = mkOpener [
        ":insert-output ${lib.getExe pkgs.scooter} --no-stdin > /dev/tty"
      ];
      C-g = mkOpener [
        ":insert-output ${lib.getExe pkgs.lazygit} > /dev/tty"
      ];
    };
  };
}
