{
  imports = [
    ./disko-config.nix
  ];

  nixpkgs.config.allowUnfree = true;

  programs = {
    fish.enable = true;
  };

  services = {
    openssh.enable = true;
    udisks2.enable = true;
  };

  custom = {
    homeManager.enable = true;
    timeZone = "Europe/Warsaw";
    users = [ "maro" ];
    misc.enable = true;

    programs = {
      hyprland.enable = true;

      networkmanager = {
        enable = true;
        iwd = true;
      };
    };

    services = {
      pipewire.enable = true;
      printing.enable = true;
    };
  };
}
