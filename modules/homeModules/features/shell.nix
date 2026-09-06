{
  flake.homeModules.shell = {
    programs = {
      nushell = {
        enable = true;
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

      atuin.enable = true;
      broot.enable = true;
      carapace.enable = true;
      dircolors.enable = true;
      fzf.enable = true;
      nix-index.enable = true;
      pay-respects.enable = true;
      zoxide.enable = true;
    };
  };
}
