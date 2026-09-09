{
  flake.homeModules.yazi = {
    lib,
    pkgs,
    ...
  }: {
    xdg.desktopEntries.yazi = {
      name = "Yazi";
      icon = ./yazi.png;
      comment = "Blazing fast terminal file manager written in Rust, based on async I/O";
      terminal = true;
      exec = "${lib.getExe pkgs.yazi} %u";
      type = "Application";
      mimeType = ["inode/directory"];
      categories = ["FileManager"];
    };
  };
}
