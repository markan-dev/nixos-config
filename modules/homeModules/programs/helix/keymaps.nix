{self, ...}: {
  flake.homeModules.helix = {
    lib,
    pkgs,
    ...
  }: let
    mkOpener = commands:
      lib.concatLists [
        [":write-all"]
        commands
        [
          ":redraw"
          ":reload-all"
          ":set mouse false"
          ":set mouse true"
        ]
      ];
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.helix.settings.keys = let
      keymaps = {
        space = {
          e = mkOpener [
            ":sh rm -f /tmp/unique-file-h21a434"
            '':insert-output ${lib.getExe pkgs'.yazi} "%{buffer_name}" --chooser-file=/tmp/unique-file-h21a434''
            ":sh printf '\x1b[?1049h\x1b[?2004h' > /dev/tty"
            ":open %sh{cat /tmp/unique-file-h21a434}"
          ];
          E = mkOpener [
            ":sh rm -f /tmp/unique-file-h21a434"
            '':insert-output ${lib.getExe pkgs'.yazi} --chooser-file=/tmp/unique-file-h21a434''
            ":sh printf '\x1b[?1049h\x1b[?2004h' > /dev/tty"
            ":open %sh{cat /tmp/unique-file-h21a434}"
          ];
          q = ":buffer-close-others";
        };
        C-k = [
          "split_selection_on_newline"
          ":sort"
          "merge_selections"
        ];
        C-h = ":reset-diff-change";
        C-q = ":buffer-close";
        C-r = mkOpener [
          ":insert-output ${lib.getExe pkgs.scooter} --no-stdin > /dev/tty"
        ];
        C-g = mkOpener [
          ":insert-output ${lib.getExe pkgs'.lazygit} > /dev/tty"
        ];
      };
    in {
      normal = keymaps;
      select = keymaps;
    };
  };
}
