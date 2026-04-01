{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  options.custom.programs.helix = {
    enable = lib.mkEnableOption "helix";
  };

  imports = [
    ./keymaps.nix
    ./language_servers.nix
    ./languages.nix
    ./settings.nix
    ./themes.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.helix.enable = true;
    xdg.configFile."helix/snippets".source = ./snippets;
    xdg.configFile."helix/external-snippets.toml".source = ./external-snippets.toml;
  };
}
