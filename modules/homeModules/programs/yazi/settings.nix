{
  flake.homeModules.yazi = {pkgs, ...}: {
    programs = {
      yazi = {
        enable = true;
        initLua = ./init.lua;
        shellWrapperName = "y";

        package = pkgs.yazi.override {
          _7zz = pkgs._7zz-rar;
        };

        extraPackages = with pkgs; [
          nushell
          ueberzugpp
        ];

        plugins = with pkgs.yaziPlugins; {
          inherit
            chmod
            git
            mount
            sudo
            ;
        };

        settings = {
          plugin = {
            prepend_fetchers = [
              {
                url = "*";
                run = "git";
                group = "git";
              }
              {
                url = "*/";
                run = "git";
                group = "git";
              }
            ];
          };

          mgr = {
            scrolloff = 255;
            ratio = [1 2 3];
          };
        };
      };
    };
  };
}
