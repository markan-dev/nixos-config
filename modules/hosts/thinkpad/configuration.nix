{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.thinkpad = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.diskoConfigurations.thinkpad
      self.nixosModules.maro-user
      self.nixosModules.thinkpad-hardware
      self.nixosModules.thinkpad-host
    ];
  };

  flake.nixosModules.thinkpad-host = {
    imports = [
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.pipewire
      self.nixosModules.printing
      self.nixosModules.stylix
      self.nixosModules.tuigreet
      self.nixosModules.vial
    ];

    config = {
      time.timeZone = "Europe/Warsaw";
      networking.hostName = "thinkpad";

      networking.wireless.iwd.enable = true;
      security.polkit.enable = true;

      hardware = {
        bluetooth.enable = true;
        enableRedistributableFirmware = true;
      };

      programs = {
        localsend.enable = true;
        niri.enable = true;
        nix-ld.enable = true;
      };

      services = {
        gvfs.enable = true;
        udisks2.enable = true;
      };

      prefs = {
        home-manager = {
          users.maro = self.homeModules.maro-user;
          sharedModules = [
            self.homeModules.lib'
          ];
        };
        host.unfreePackages = [];
      };
    };
  };
}
