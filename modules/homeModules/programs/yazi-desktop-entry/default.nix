{self, ...}: {
  flake.homeModules.yazi-desktop-entry = {
    pkgs,
    lib,
    ...
  }: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    xdg.desktopEntries.yazi = {
      name = "Yazi";
      icon = ./yazi.png;
      comment = "Blazing fast terminal file manager written in Rust, based on async I/O";
      terminal = true;
      exec = "${lib.getExe pkgs'.yazi} %u";
      type = "Application";
      mimeType = [
        "inode/directory"
      ];
      categories = [
        "Utility"
        "Core"
        "System"
        "FileTools"
        "FileManager"
        "ConsoleOnly"
      ];
    };
  };
}
