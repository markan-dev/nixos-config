{
  flake.nixosModules.maro-user = {pkgs, ...}: {
    users.users.maro = {
      isNormalUser = true;
      extraGroups = ["wheel" "dialout"];
      initialPassword = "maro";
      shell = pkgs.nushell;
    };
  };
}
