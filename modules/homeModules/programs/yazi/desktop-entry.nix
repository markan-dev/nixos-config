{
  flake.homeModules.yazi = {
    xdg.desktopEntries.yazi = {
      name = "Yazi";
      icon = ./yazi.png;
      comment = "Blazing fast terminal file manager written in Rust, based on async I/O";
      terminal = true;
      exec = "yazi %u";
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
