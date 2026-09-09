{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    niri = lib.getExe pkgs.niri;
    notify = lib.getExe pkgs'.notify;
    dmenu = lib.getExe pkgs'.dmenu;
    wl-copy = lib.getExe' pkgs.wl-clipboard "wl-copy";
    wl-mirror = lib.getExe pkgs.wl-mirror;
  in {
    packages.niri-utils = pkgs.writers.writeNuBin "niri-utils" ''
      def main [] {}

      def "main force-kill" [] {
        let pid = ${niri} msg --json focused-window
        | from json
        | get --optional pid

        if $pid != null {
          kill $pid
          (
            ${notify}
            --category system
            System
            $"Killed window with pid: ($pid)"
          )
        }
      }

      def "main pick-color" [] {
        let color = (
          ${niri} msg pick-color
          | parse --regex 'Hex: (?P<hex>\S+)'
          | get --optional 0.hex
        )

        if $color == null {
          exit
        }

        $color | ${wl-copy}

        (
          ${notify}
          "Color saved"
          $"<b><span foreground='($color)'>($color)</span></b> copied to the clipboard"
        )
      }

      def "main focus-window" [] {
        let windows = ${niri} msg --json windows | from json

        let index = (
          $windows
          | each {|w| $"\(($w.workspace_id)) [($w.app_id)] - ($w.title)" }
          | to text
          | ${dmenu} --placeholder "Focus" --index
          | into int
        )

        if $index == null {
          exit
        }

        $windows
        | get $index
        | get id
        | ${niri} msg action focus-window --id $in
      }

      def "main mirror-output" [] {
        let output = (
          ${niri} msg --json outputs
          | from json
          | columns
          | to text
          | ${dmenu} --placeholder "Mirror"
        )

        if $output != null {
          ${wl-mirror} $output
        }
      }
    '';
  };
}
