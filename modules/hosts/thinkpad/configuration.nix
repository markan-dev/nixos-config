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

      self.nixosModules.maroUser

      self.nixosModules.fonts
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.niri
      self.nixosModules.pipewire
      self.nixosModules.printing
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
        nix-ld.enable = true;
      };

      services = {
        udisks2.enable = true;
        displayManager = {
          defaultSession = "niri";
          gdm.enable = true;
        };
      };
    };
  };
}
