{self, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};

    playerctl = lib.getExe pkgs.playerctl;
    notify = lib.getExe pkgs'.notify;
  in {
    packages.player-utils = pkgs.writers.writeNuBin "player-utils" ''
      def main [] {}

      def "main next" [--previous] {
        let arg = if $previous { "previous" } else { "next" }
        let summary = if $previous { "     Previous" } else { "     Next" }

        let title = query-player $arg [metadata title]

        if $title != null {
          (
            ${notify}
            --category player
            --tag osd
            $summary
            $title
          )
        }
      }

      def "main stop" [] {
        let status = ${playerctl} status | complete | get stdout | str trim

        if $status != Playing {
          exit
        }

        ${playerctl} stop

        (
          ${notify}
          --category player
          --tag osd
          "   Stopped"
        )
      }

      def "main play-pause" [] {
        let status = query-player play-pause [status]
        let title = ${playerctl} metadata title

        let summary = match $status {
          Playing => "   Playing"
          Paused => "   Paused"
          _ => null
        }

        if $summary != null {
          (
            ${notify}
            --category player
            --tag osd
            $summary
            $title
          )
        }
      }

      def query-player [
        action: string,
        getter: list<string>,
      ] {
        let value = ${playerctl} ...$getter | complete | get stdout | str trim
        ${playerctl} $action

        for _ in 1..20 {
          let new_value = (
            ${playerctl} ...$getter
            | complete
            | get stdout
            | str trim
          )
          if $new_value != $value {
            return $new_value
            break
          }
          sleep 100ms
        }
      }
    '';
  };
}
