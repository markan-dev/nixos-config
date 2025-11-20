{
  programs.nixvim.plugins.colorizer = {
    enable = true;
    settings = {
      filetypes = {
        css = {
          names = true;
          rgb_fn = true;
        };
      };
      user_commands = [
        "ColorizerToggle"
        "ColorizerReloadAllBuffers"
      ];
      user_default_options = {
        mode = "virtualtext";
        names = false;
        virtualtext = "■ ";
      };
    };
  };
}
