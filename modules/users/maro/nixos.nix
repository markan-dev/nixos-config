{self, ...}: {
  flake.nixosModules.maroUser = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    users.users.maro = {
      isNormalUser = true;
      extraGroups = ["wheel" "dialout" "tty"];
      initialPassword = "maro";
      shell = pkgs.fish;
    };

    programs.fish = {
      enable = true;
      package = pkgs'.fish;
    };
  };
}
