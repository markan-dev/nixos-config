{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.thinkpad = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.diskoConfigurations.default
      self.nixosModules.maro-user
      self.nixosModules.thinkpad-hardware
      self.nixosModules.thinkpad-host
    ];
  };

  flake.nixosModules.thinkpad-host = {
    imports = [
      self.nixosModules.boot-loader
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.locale
      self.nixosModules.niri
      self.nixosModules.pipewire
      self.nixosModules.stylix
      self.nixosModules.tuigreet
      self.nixosModules.vial
    ];

    config = {
      networking.hostName = "thinkpad";
      prefs.locale = "en_US.UTF-8";
      time.timeZone = "Europe/Warsaw";

      networking.wireless.iwd.enable = true;
      security.polkit.enable = true;
      hardware.bluetooth.enable = true;

      programs = {
        localsend.enable = true;
        nix-ld.enable = true;
      };

      services = {
        gvfs.enable = true;
        ipp-usb.enable = true;
        printing.enable = true;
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
