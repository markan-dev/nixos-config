{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.thinkpad-host = {
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.thinkpad
      self.nixosModules.thinkpadHardware
      self.nixosModules.maro-user

      self.nixosModules.greeter
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.pipewire
      self.nixosModules.printing
      self.nixosModules.stylix
      self.nixosModules.vial
    ];

    config = {
      networking.wireless.iwd.enable = true;
      hardware.bluetooth.enable = true;
      security.polkit.enable = true;

      time.timeZone = "Europe/Warsaw";
      networking.hostName = "thinkpad";

      programs = {
        localsend.enable = true;
        niri.enable = true;
        nix-ld.enable = true;
      };

      services = {
        udisks2.enable = true;
      };

      prefs = {
        home-manager = {
          users.maro = self.homeModules.maro-user;
          sharedModules = [
            self.homeModules.lib'
          ];
        };
        greeter.defaultSession = lib.getExe' pkgs.niri "niri-session";
        host.unfreePackages = [];
      };
    };
  };
}
