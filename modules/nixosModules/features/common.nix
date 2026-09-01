{self, ...}: {
  flake.nixosModules.common-features = {
    imports = [
      self.nixosModules.fonts
      self.nixosModules.printers
    ];
  };
}
