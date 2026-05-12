{self, ...}: {
  flake.homeModules.common-features = {
    imports = [
      self.homeModules.dark-theme
      self.homeModules.default-apps
      self.homeModules.pointer-cursor
      self.homeModules.user
    ];
  };
}
