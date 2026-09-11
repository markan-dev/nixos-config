{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.legion-host = {
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.legion
      self.nixosModules.legionHardware
      self.nixosModules.maro-user

      self.nixosModules.docker
      self.nixosModules.greeter
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.lampp
      self.nixosModules.obs-studio
      self.nixosModules.pipewire
      self.nixosModules.stylix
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
        niri = {
          enable = true;
          useNautilus = false;
        };
        nix-ld.enable = true;
      };

      services = {
        udisks2.enable = true;
      };

      environment.systemPackages = with pkgs; [
        pkgs'.bottles
        spotify
      ];

      prefs = {
        home-manager = {
          users.maro = self.homeModules.maro-user;
          sharedModules = [
            self.homeModules.lib'
          ];
        };

        greeter.defaultSession = lib.getExe' pkgs.niri "niri-session";

        host.unfreePackages = [
          "steam"
          "steam-unwrapped"
          "spotify"

          # "nvidia-x11"
        ];

        # nvidia = {
        #   buses = {
        #     amdgpu = "PCI:34:0:0";
        #     intel = ""
        #     nvidia = "PCI:1:0:0";
        #   };
        # };
      };
    };
  };
}
