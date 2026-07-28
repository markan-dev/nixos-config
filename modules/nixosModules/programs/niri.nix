{self, ...}: {
  flake.nixosModules.niri = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.niri = {
      enable = true;
      package = pkgs'.niri;
      useNautilus = false;
    };
  };
}
