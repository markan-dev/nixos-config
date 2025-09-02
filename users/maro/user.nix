{ pkgs, ... }:
{
  isNormalUser = true;
  extraGroups = [
    "wheel"
    "networkmanager"
  ];
  shell = pkgs.fish;
}
