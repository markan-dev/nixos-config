{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.legionHost = {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.legion
      self.nixosModules.legionHardware
      self.nixosModules.host

      self.nixosModules.maroUser

      self.nixosModules.common-features
      self.nixosModules.docker
      self.nixosModules.home-manager
      self.nixosModules.niri
      self.nixosModules.obs-studio
      self.nixosModules.steam
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = {
      time.timeZone = "Europe/Warsaw";
      networking.hostName = "legion";

      services = {
        gnome.gnome-keyring.enable = true;
        udisks2.enable = true;
      };

      prefs = {
        unfreePackages = [
          "7zz"
          "uasm"
          "steam"
          "steam-unwrapped"
        ];

        home-manager.commonModules = [
          self.homeModules.steam-patched
        ];

        # nvidia = {
        #   buses = {
        #     nvidia = "PCI:1:0:0";
        #     amdgpu = "PCI:34:0:0";
        #   };
        # };
      };
    };
  };
}
