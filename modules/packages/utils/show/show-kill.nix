{
  perSystem = {pkgs, ...}: {
    packages.show-kill = pkgs.writeShellApplication {
      name = "show-kill";

      text = ''
        notify-send -u normal -c kill "Kill" "$1"
      '';

      runtimeInputs = with pkgs; [
        libnotify
      ];
    };
  };
}
