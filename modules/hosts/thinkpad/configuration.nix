{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.thinkpadHost = {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.thinkpad
      self.nixosModules.thinkpadHardware
      self.nixosModules.host

      self.nixosModules.maroUser

      self.nixosModules.common-features
      self.nixosModules.home-manager
      self.nixosModules.niri
      self.nixosModules.vial
    ];

    config = {
      time.timeZone = "Europe/Warsaw";
      networking.hostName = "thinkpad";

      services = {
        gnome.gnome-keyring.enable = true;
        udisks2.enable = true;
      };

      prefs = {
        unfreePackages = [
          "7zz"
          "uasm"
        ];
      };
    };
  };
}
