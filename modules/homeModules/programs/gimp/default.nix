{
  flake.homeModules.gimp = {
    config,
    pkgs,
    ...
  }: {
    config = {
      home.packages = with pkgs; [
        gimp
      ];

      mutable-config.gimp = {
        config = ./config;
        dir = "${config.xdg.configHome}/GIMP/3.2";
      };
    };
  };
}
