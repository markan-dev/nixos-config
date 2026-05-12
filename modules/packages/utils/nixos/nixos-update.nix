{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.nixos-update = pkgs.writeShellApplication {
      name = "nixos-update";

      text = ''
        if sudo nix flake update --flake "$1"; then
          show-system "Upgrade finished"
        else
          show-system "Upgrade failed"
        fi
      '';

      runtimeInputs = [
        pkgs'.show-system
      ];
    };
  };
}
