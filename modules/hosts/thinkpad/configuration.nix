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
      self.nixosModules.pipewire
      self.nixosModules.vial
    ];

    config = {
      networking.wireless.iwd.enable = true;

      programs = {
        localsend.enable = true;
        nix-ld.enable = true;
      };

      services = {
        udisks2.enable = true;
        displayManager = {
          defaultSession = "niri";
          gdm.enable = true;
        };
      };

      prefs = {
        host = {
          timeZone = "Europe/Warsaw";
          hostName = "thinkpad";
        };
      };
    };
  };
}
