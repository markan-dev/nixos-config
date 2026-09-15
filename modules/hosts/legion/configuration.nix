{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.legion = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.diskoConfigurations.legion
      self.nixosModules.legion-hardware
      self.nixosModules.legion-host
      self.nixosModules.maro-user
    ];
  };

  flake.nixosModules.legion-host = {pkgs, ...}: {
    imports = [
      self.nixosModules.docker
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.lampp
      self.nixosModules.obs-studio
      self.nixosModules.pipewire
      self.nixosModules.printing
      self.nixosModules.steam
      self.nixosModules.stylix
      self.nixosModules.tuigreet
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      time.timeZone = "Europe/Warsaw";
      networking.hostName = "legion";

      networking.wireless.iwd.enable = true;
      security.polkit.enable = true;

      hardware = {
        bluetooth.enable = true;
        enableRedistributableFirmware = true;
        firmware = [
          (pkgs.linux-firmware.overrideAttrs (_: {
            version = "20260810";
            src = pkgs.fetchFromGitLab {
              owner = "kernel-firmware";
              repo = "linux-firmware";
              tag = "20260810";
              hash = "sha256-P/fPpqaatp8Z2GV+I/OChiWGn6AhV+8w1RMFuX/LqHc=";
            };
          }))
        ];
      };

      programs = {
        localsend.enable = true;
        niri = {
          enable = true;
          useNautilus = false;
        };
        nix-ld.enable = true;
      };

      services = {
        gvfs.enable = true;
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
