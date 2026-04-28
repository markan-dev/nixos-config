{
  flake.nixosModules.maroUser = {pkgs, ...}: {
    users.users.maro = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];
      initialPassword = "maro";
      shell = pkgs.fish;
    };

    programs.fish.enable = true;
  };
}
