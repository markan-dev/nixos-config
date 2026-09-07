{self, ...}: {
  flake.homeModules.shell = {
    pkgs,
    config,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs = {
      nushell = {
        enable = true;
        environmentVariables = {
          NH_OS_FLAKE = "${config.home.homeDirectory}/nixos-config";
          EDITOR = pkgs'.helix;
        };
        settings = {
          show_banner = false;
          edit_mode = "vi";
        };
      };

      nix-your-shell = {
        enable = true;
        nix-output-monitor.enable = true;
      };

      starship = {
        enable = true;
        settings = {
          add_newline = false;
        };
      };

      carapace.enable = true;
      fzf.enable = true;
      zoxide.enable = true;
    };
  };
}
