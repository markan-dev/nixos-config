{self, ...}: {
  flake.homeModules.fish = {
    config,
    lib,
    pkgs,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    cfg = config.prefs.fish;

    mkYaziPlugins = map (
      {
        name,
        src,
        ...
      }: {
        inherit name src;
      }
    );
  in {
    options = {
      prefs.fish.shellInit = lib.mkOption {default = "";};
    };

    config = {
      programs = {
        man.generateCaches = false;
        fish = {
          enable = true;
          package = pkgs'.fish;

          plugins = with pkgs.fishPlugins;
            mkYaziPlugins [
              fzf-fish
              hydro
              sponge
            ];

          interactiveShellInit = with config.colorScheme.palette;
            ''
              set fish_greeting
              bind \cz 'fg &>/dev/null'

              set hydro_color_duration ${base09}
              set hydro_color_error ${base08}
              set hydro_color_git ${base0E}
              set hydro_color_prompt ${base0D}
              set hydro_color_pwd ${base0B}
              set hydro_color_start ${base0D}
            ''
            + cfg.shellInit;
        };
      };
    };
  };
}
