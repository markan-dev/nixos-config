{
  perSystem = {pkgs, ...}: {
    packages.show = pkgs.writeShellApplication {
      name = "show";

      text = ''
        notify-send -u normal "$1" "$2"
      '';

      runtimeInputs = with pkgs; [
        libnotify
      ];
    };
  };
}
