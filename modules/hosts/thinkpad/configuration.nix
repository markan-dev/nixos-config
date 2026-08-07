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
      self.nixosModules.greetd
      self.nixosModules.home-manager
      self.nixosModules.iwd
      self.nixosModules.niri
      self.nixosModules.nix-ld
      self.nixosModules.pipewire
      self.nixosModules.udisks2
      self.nixosModules.vial
    ];

    config = {
      prefs = {
        host = {
          timeZone = "Europe/Warsaw";
          hostName = "thinkpad";
        };
      };
    };
  };
}
