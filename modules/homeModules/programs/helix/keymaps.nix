{self, ...}: {
  flake.homeModules.helix = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.helix.settings.keys = let
      keymaps = {
        space = {
          e = [
            '':sh rm -f /tmp/unique-file1''
            '':insert-output yazi "%{buffer_name}" --chooser-file=/tmp/unique-file1''
            '':sh printf "\x1b[?1049h\x1b[?2004h" > /dev/tty''
            '':open %sh{cat /tmp/unique-file1}''
            '':redraw''
            '':reload-all''
            '':set mouse false''
            '':set mouse true''
          ];
          E = [
            '':sh rm -f /tmp/unique-file2''
            '':insert-output yazi --chooser-file=/tmp/unique-file2''
            '':sh printf "\x1b[?1049h\x1b[?2004h" > /dev/tty''
            '':open %sh{cat /tmp/unique-file2}''
            '':redraw''
            '':reload-all''
            '':set mouse false''
            '':set mouse true''
          ];
          u = ":reset-diff-change";
          q = ":buffer-close";
          Q = ":buffer-close-others";
          o = [
            "split_selection_on_newline"
            ":sort"
            "merge_selections"
          ];
        };
        C-r = [
          '':write-all''
          '':insert-output ${lib.getExe pkgs'.find-and-replace} "%{selection}" >/dev/tty''
          '':redraw''
          '':reload-all''
        ];
      };
    in {
      normal = keymaps;
      select = keymaps;
    };
  };
}
