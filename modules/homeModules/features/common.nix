{self, ...}: {
  flake.homeModules.common-features = {
    imports = [
      self.homeModules.auto-mount
      self.homeModules.default-apps
      self.homeModules.misc
      self.homeModules.shell-aliases
      self.homeModules.user
    ];
  };
}
