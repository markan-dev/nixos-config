{
  flake.homeModules.fish = {pkgs, ...}: let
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
    programs = {
      man.generateCaches = false;
      fzf.enable = true;
      fish = {
        enable = true;
        plugins = with pkgs.fishPlugins;
          mkYaziPlugins [
            fzf-fish
            hydro
          ];

        interactiveShellInit = ''
          set fish_greeting
          bind \cz 'fg &>/dev/null'
        '';
      };
    };
  };
}
