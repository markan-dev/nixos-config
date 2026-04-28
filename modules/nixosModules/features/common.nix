{self, ...}: {
  flake.nixosModules.common-features = {
    imports = [
      self.nixosModules.fonts
      self.nixosModules.hardware
      self.nixosModules.misc
      self.nixosModules.network
      self.nixosModules.printing
      self.nixosModules.sound
      self.nixosModules.system
    ];
  };
}
