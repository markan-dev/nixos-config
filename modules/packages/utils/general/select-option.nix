{
  perSystem = {pkgs, ...}: {
    packages.select-option = pkgs.writeShellApplication {
      name = "select-option";

      text = ''
        fuzzel -d --placeholder "$@"
      '';

      runtimeInputs = with pkgs; [
        fuzzel
      ];
    };
  };
}
