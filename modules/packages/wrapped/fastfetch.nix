{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.fastfetch = inputs.wrapper-modules.wrappers.fastfetch.wrap {
      inherit pkgs;

      settings = {
        logo = null;
        display = {
          separator = " -> ";
          color = "blue";
        };
        modules = [
          "title"
          "break"
          {
            type = "uptime";
            keyColor = "red";
          }
          "break"
          {
            type = "os";
            keyColor = "yellow";
          }
          {
            type = "host";
            keyColor = "yellow";
          }
          {
            type = "packages";
            keyColor = "yellow";
          }
          "break"
          {
            type = "gpu";
            keyColor = "green";
          }
          {
            type = "cpu";
            keyColor = "green";
          }
          "break"
          {
            type = "monitor";
            keyColor = "cyan";
          }
          {
            type = "battery";
            keyColor = "cyan";
          }
          {
            type = "disk";
            keyColor = "cyan";
          }
          "break"
          {
            type = "colors";
            symbol = "circle";
          }
          "break"
        ];
      };
    };
  };
}
