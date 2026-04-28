{
  flake.homeModules.fastfetch = {pkgs, ...}: {
    programs.fastfetch = {
      enable = true;
      package = pkgs.fastfetchMinimal;

      settings = {
        modules = [
          "title"
          "separator"
          "os"
          "host"
          "uptime"
          "break"
          "packages"
          "monitor"
          "cpu"
          "gpu"
          "memory"
          "disk"
          "battery"
          "break"
          "colors"
        ];
      };
    };
  };
}
