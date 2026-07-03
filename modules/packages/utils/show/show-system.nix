{
  perSystem = {pkgs, ...}: {
    packages.show-system = pkgs.writeShellApplication {
      name = "show-system";

      text = ''
        notify-send -u normal -c system "System" "$1"
      '';

      runtimeInputs = with pkgs; [
        libnotify
      ];
    };
  };
}
