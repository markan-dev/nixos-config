{self, ...}: {
  flake.nixosModules.common-features = {
    imports = [
      self.nixosModules.bluetooth
      self.nixosModules.bootloader
      self.nixosModules.fonts
      self.nixosModules.graphics
      self.nixosModules.network
      self.nixosModules.polkit
      self.nixosModules.printing
      self.nixosModules.scanning
      self.nixosModules.sound
    ];
  };
}
