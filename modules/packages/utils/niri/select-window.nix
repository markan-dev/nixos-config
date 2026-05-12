{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.select-window = pkgs.writeShellApplication {
      name = "select-window";

      text = ''
        index=$(niri msg --json windows |
          jq -r '.[] | "(\(.workspace_id)) [\(.app_id)] - \(.title)"' |
          select-option "Focus" --index)

        if [ "$index" ]; then
          id=$(niri msg --json windows | jq -r --argjson i "$index" '.[$i].id')
          niri msg action focus-window --id "$id"
        fi
      '';

      runtimeInputs = with pkgs; [
        pkgs'.select-option
        jq
        niri
      ];
    };
  };
}
