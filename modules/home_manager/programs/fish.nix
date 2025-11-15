{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.fish;
in {
  options.custom.programs.fish = {
    enable = lib.mkEnableOption "fish";
  };

  config = lib.mkIf cfg.enable {
    programs = let
      mkYaziPlugins = map ({
        name,
        src,
        ...
      }: {inherit name src;});
    in {
      man.generateCaches = false;
      fish = {
        enable = true;

        plugins = with pkgs.fishPlugins;
          mkYaziPlugins [
            autopair
            hydro
            sponge
            {
              name = "abbreviation-tips";
              src = pkgs.fetchFromGitHub {
                owner = "Gazorby";
                repo = "fish-abbreviation-tips";
                rev = "8ed76a62bb044ba4ad8e3e6832640178880df485";
                sha256 = "sha256-F1t81VliD+v6WEWqj1c1ehFBXzqLyumx5vV46s/FZRU=";
              };
            }
          ];

        interactiveShellInit = with config.colorScheme.palette; ''
          set fish_greeting
          fish_vi_key_bindings
          set hydro_color_duration ${base09}
          set hydro_color_error ${base08}
          set hydro_color_git ${base0E}
          set hydro_color_prompt ${base0D}
          set hydro_color_pwd ${base0B}
          set hydro_color_start ${base0D}
        '';

        loginShellInit = ''
          if uwsm check may-start
            exec uwsm start hyprland
          end
        '';
      };
    };
  };
}
