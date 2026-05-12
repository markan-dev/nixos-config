{
  perSystem = {pkgs, ...}: {
    packages.get-volume = pkgs.writeShellApplication {
      name = "get-volume";

      text = ''
        wpctl get-volume "$1" | awk '{printf("%d", $2 * 100)}'
      '';

      runtimeInputs = with pkgs; [
        wireplumber
      ];
    };
  };
}
