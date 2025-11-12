{
  programs.nixvim.plugins = {
    ts-autotag.enable = true;
    emmet = {
      enable = true;
      settings = {
        leader = "<C-Z>";
        mode = "inv";
        settings = {
          html = {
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
            lang = "en";
            charset = "utf-8";
          };
        };
      };
    };
  };
}
