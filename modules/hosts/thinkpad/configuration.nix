{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.thinkpadHost = {
    imports = [
      self.nixosModules.thinkpadHardware

      inputs.disko.nixosModules.disko
      self.diskoConfigurations.thinkpad

      self.nixosModules.common-features

      self.nixosModules.maroUser

      self.nixosModules.home-manager
      self.nixosModules.niri
      self.nixosModules.vial
    ];

    config = {
      time.timeZone = "Europe/Warsaw";
      networking.hostName = "legion";

      prefs = {
        unfreePackages = [
          "7zz"
          "uasm"
        ];
      };
    };
  };
}
