{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.force-kill = pkgs.writeShellApplication {
      name = "force-kill";

      text = ''
        pid=$(niri msg --json focused-window | jq '.pid')

        if [ "$pid" ]; then
          kill "$pid"
          show-kill "Killed window with pid: $pid"
        else
          show-kill "There is no window to kill"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show-kill
        jq
        niri
      ];
    };
  };
}
