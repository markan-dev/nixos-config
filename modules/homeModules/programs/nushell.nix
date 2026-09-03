{
  flake.homeModules.nushell = {
    lib,
    pkgs,
    ...
  }: {
    programs.nushell = {
      enable = true;

      settings = {
        show_banner = false;
        completions.external = {
          enable = true;
          max_results = 200;
        };
        use_kitty_protocol = true;
      };

      configFile.text = ''
        mkdir ($nu.data-dir | path join "vendor/autoload")
        ${lib.getExe pkgs.starship} init nu
          | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")
      '';
    };
  };
}
