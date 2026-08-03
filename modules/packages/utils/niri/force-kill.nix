{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.force-kill = pkgs.writeShellApplication {
      name = "force-kill";

      text = ''
        pid=$(niri msg --json focused-window | jq '.pid // empty')

        if [ -n "$pid" ]; then
          kill "$pid"
          show-system "Killed window with pid: $pid"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.show-system
        jq
        niri
      ];
    };
  };
}
