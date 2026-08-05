{
  perSystem = {pkgs, ...}: {
    packages.show-player = pkgs.writeShellApplication {
      name = "show-player";

      text = ''
        notify-send -u low -c "player" -h string:x-dunst-stack-tag:player "$1" "$2"
      '';

      runtimeInputs = with pkgs; [
        libnotify
      ];
    };
  };
}
