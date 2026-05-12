{self, ...}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.nix-collect-garbage = pkgs.writeShellApplication {
      name = "nix-collect-garbage";

      text = ''
        if sudo nix-collect-garbage -d; then
          show-system "Garbage collected"
        else
          show-system "Garbage collection failed"
        fi
      '';

      runtimeInputs = [
        pkgs'.show-system
      ];
    };
  };
}
