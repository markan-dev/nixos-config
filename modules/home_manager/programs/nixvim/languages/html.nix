{config, ...}:{
    programs.nixvim.plugins = {
        emmet = {
            enable = true;
            settings = {
              leader = "<C-Z>";
              mode = "inv";
              settings = {
                html = {
                  default_attributes = {
                    option = {
                      value = config.lib.nixvim.mkraw "nil";
                    };
                    textarea = {
                      cols = 10;
                      id = config.lib.nixvim.mkraw "nil";
                      name = config.lib.nixvim.mkraw "nil";
                      rows = 10;
                    };
                  };
                  snippets = {
                    "html:5" = ''
                      <!doctype html>
                      <html lang=\"$\{lang}\">
                      <head>
                      \t<meta charset=\"$\{charset}\">
                      \t<title></title>
                      \t<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
                      </head>
                      <body>\n\t$\{child}|\n</body>
                      </html>
                    '';
                  };
                };
                variables = {
                  lang = "ja";
                };
              };
            };
        };
    };
}
