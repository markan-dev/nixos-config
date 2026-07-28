{
  perSystem = {pkgs, ...}: {
    packages.librewolf = pkgs.writeShellApplication {
      name = "librewolf";
      text = ''
        librewolf "$@"
      '';

      runtimeInputs = with pkgs; [
        librewolf
      ];
    };
  };
}
