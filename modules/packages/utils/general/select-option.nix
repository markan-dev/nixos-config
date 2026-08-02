{
  perSystem = {pkgs, ...}: {
    packages.select-option = pkgs.writeShellApplication {
      name = "select-option";

      text = ''
        fuzzel -d --placeholder "$@" || true
      '';

      runtimeInputs = with pkgs; [
        fuzzel
      ];
    };
  };
}
