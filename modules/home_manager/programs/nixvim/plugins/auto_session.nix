{
  programs.nixvim.plugins.auto-session = {
    enable = true;
    settings = {
      allowed_dirs = [
        "School/*"
        "Work/*"
      ];
    };
  };
}
