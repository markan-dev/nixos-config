{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.legionHost = {pkgs, ...}: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.legion
      self.nixosModules.legionHardware
      self.nixosModules.maroUser

      self.nixosModules.docker
      self.nixosModules.fonts
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.lampp
      self.nixosModules.niri
      self.nixosModules.obs-studio
      self.nixosModules.pipewire
      self.nixosModules.printing
      self.nixosModules.steam
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      networking.wireless.iwd.enable = true;
      hardware.bluetooth.enable = true;
      security.polkit.enable = true;

      time.timeZone = "Europe/Warsaw";
      networking.hostName = "legion";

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

      environment.systemPackages = [
        pkgs'.bottles
      ];

      prefs = {
        host.unfreePackages = [
          "steam"
          "steam-unwrapped"

          # "nvidia-x11"
        ];

        # nvidia = {
        #   buses = {
        #     nvidia = "PCI:1:0:0";
        #     amdgpu = "PCI:34:0:0";
        #   };
        # };
      };
    };
  };
}
