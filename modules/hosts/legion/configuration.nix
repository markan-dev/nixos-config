{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.legionHost = {
    imports = [
      self.nixosModules.legionHardware

      inputs.disko.nixosModules.disko
      self.diskoConfigurations.legion

      self.nixosModules.common-features

      self.nixosModules.maroUser

      self.nixosModules.home-manager
      self.nixosModules.niri
      self.nixosModules.docker
      self.nixosModules.obs-studio
      self.nixosModules.steam
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = {
      environment.loginShellInit = ''
        rfkill unblock bluetooth
      '';

      time.timeZone = "Europe/Warsaw";
      networking.hostName = "legion";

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
