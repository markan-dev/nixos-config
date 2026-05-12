{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.nixos-rebuild = pkgs.writeShellApplication {
      name = "nixos-rebuild";

      text = ''
        if sudo nixos-rebuild switch --show-trace --flake "$1"; then
          show-system "Rebuild finished"
        else
          show-system "Rebuild failed"
        fi
      '';

      runtimeInputs = [
        pkgs'.show-system
      ];
    };
  };
}
