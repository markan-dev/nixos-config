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
      self.nixosModules.host

      self.nixosModules.maroUser

      self.nixosModules.common-features
      self.nixosModules.docker
      self.nixosModules.greetd
      self.nixosModules.home-manager
      self.nixosModules.iwd
      self.nixosModules.localsend
      self.nixosModules.niri
      self.nixosModules.nix-ld
      self.nixosModules.obs-studio
      self.nixosModules.pipewire
      self.nixosModules.steam
      self.nixosModules.udisks2
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      environment.systemPackages = [
        pkgs'.bottles
      ];

      prefs = {
        host = {
          timeZone = "Europe/Warsaw";
          hostName = "legion";

          unfreePackages = [
            "steam"
            "steam-unwrapped"

            # "nvidia-x11"
          ];
        };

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
