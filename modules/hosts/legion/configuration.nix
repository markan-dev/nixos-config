{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.legion = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.diskoConfigurations.default
      self.nixosModules.legion-hardware
      self.nixosModules.legion-host
      self.nixosModules.maro-user
    ];
  };

  flake.nixosModules.legion-host = {pkgs, ...}: {
    imports = [
      self.nixosModules.avahi
      self.nixosModules.boot-loader
      self.nixosModules.home-manager
      self.nixosModules.host
      self.nixosModules.locale
      self.nixosModules.niri
      self.nixosModules.obs-studio
      self.nixosModules.pipewire
      self.nixosModules.scanning
      self.nixosModules.steam
      self.nixosModules.stylix
      self.nixosModules.tuigreet
      self.nixosModules.vial

      # self.nixosModules.nvidia
    ];

    config = {
      networking.hostName = "legion";
      prefs.locale = "en_US.UTF-8";
      time.timeZone = "Europe/Warsaw";

      hardware.bluetooth.enable = true;
      networking.wireless.iwd.enable = true;
      security.polkit.enable = true;
      virtualisation.libvirtd.enable = true;

      programs = {
        ladybird.enable = true;
        localsend.enable = true;
        nix-ld.enable = true;
      };

      services = {
        gvfs.enable = true;
        ipp-usb.enable = true;
        printing.enable = true;
        udisks2.enable = true;
      };

      environment.systemPackages = with pkgs; [
        (bottles.override {removeWarningPopup = true;})
        brasero
        eartag
        ffmpeg
        gnome-boxes
        gnome-disk-utility
        kdePackages.kdenlive
        kicad-small
        simple-scan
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
          "lsfg-vk"
          "spotify"
          "steam"
          "steam-unwrapped"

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
