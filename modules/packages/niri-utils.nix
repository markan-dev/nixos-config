{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    dmenu = lib.getExe pkgs'.dmenu;
    niri = lib.getExe pkgs.niri;
    notify-send = lib.getExe' pkgs.libnotify "notify-send";
    wl-copy = lib.getExe' pkgs.wl-clipboard "wl-copy";
    wl-mirror = lib.getExe pkgs.wl-mirror;
  in {
    packages.niri-utils = pkgs.writers.writeNuBin "niri-utils" ''
      def main [] {}

      def "main force-kill" [] {
        let pid = ${niri} msg --json focused-window
        | from json
        | get --optional pid

        if ($pid | is-not-empty) {
          kill $pid
          ${notify-send} System $"Killed window with pid: ($pid)"
        }
      }

      def "main pick-color" [] {
        let color = ${niri} msg pick-color
        | parse --regex 'Hex: (?P<hex>\S+)'
        | get --optional 0.hex

        if ($color | is-empty) {
          exit
        }

        $color | ${wl-copy}

        ${notify-send} "Color saved" $"<b><span foreground='($color)'>($color)</span></b> copied to the clipboard"
        print $color
      }

      def "main focus-window" [] {
        let windows = ${niri} msg --json windows | from json

        let index = $windows
        | each {|w| $"\(($w.workspace_id)) [($w.app_id)] - ($w.title)" }
        | to text
        | ${dmenu} --placeholder "Focus" --index

        if ($index | is-empty) {
          exit
        }

        $windows
        | get ($index | into int)
        | get id
        | ${niri} msg action focus-window --id $in
      }

      def "main mirror-output" [output?: string] {
        let outputs = ${niri} msg --json outputs
        | from json
        | columns

        let output = if ($output | is-empty) {
          $outputs
          | to text
          | ${dmenu} --placeholder "Mirror"
        } else {
          $output
        }

        if ($output | is-empty) {
          exit
        }

        if $output not-in $outputs {
          print $"Output '($output)' does not exist"
          exit
        }

        ${wl-mirror} $output
      }
    '';
  };
}
