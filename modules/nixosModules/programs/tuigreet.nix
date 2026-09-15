{
  flake.nixosModules.tuigreet = {
    lib,
    pkgs,
    ...
  }: {
    environment.etc."tuigreet/config.toml".source =
      pkgs.writers.writeTOML "config.toml"
      {
        display = {
          show_time = true;
          issue = false;
        };

        secret = {
          mode = "characters";
          characters = "*";
        };

        remember = {
          user_session = true;
          username = true;
        };

        theme = {
          action = "white";
          border = "lightblue";
          button = "lightblue";
          container = "black";
          input = "white";
          prompt = "white";
          text = "lightblue";
          time = "yellow";
        };
      };

    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = lib.getExe pkgs.tuigreet;
          user = "greeter";
        };
      };
    };
  };
}
