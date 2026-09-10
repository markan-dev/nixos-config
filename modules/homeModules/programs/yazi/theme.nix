{
  flake.homeModules.yazi = {
    programs.yazi.theme = {
      mgr = {
        marker_copied = {
          fg = "green";
          bg = "green";
        };
        marker_cut = {
          fg = "red";
          bg = "red";
        };
        marker_marked = {
          fg = "cyan";
          bg = "cyan";
        };
        marker_selected = {
          fg = "yellow";
          bg = "yellow";
        };
        count_copied = {
          fg = "black";
          bg = "green";
        };
        count_cut = {
          fg = "black";
          bg = "red";
        };
        count_selected = {
          fg = "black";
          bg = "yellow";
        };
      };

      tabs = {
        active = {
          fg = "black";
          bg = "blue";
          bold = true;
        };
        inactive = {
          fg = "blue";
          bg = "darkgray";
        };
      };

      mode = {
        normal_main = {
          fg = "black";
          bg = "blue";
          bold = true;
        };
        normal_alt = {
          fg = "blue";
          bg = "darkgray";
        };

        select_main = {
          fg = "black";
          bg = "cyan";
          bold = true;
        };
        select_alt = {
          fg = "cyan";
          bg = "darkgray";
        };

        unset_main = {
          fg = "black";
          bg = "lightmagenta";
          bold = true;
        };
        unset_alt = {
          fg = "lightmagenta";
          bg = "darkgray";
        };
      };

      status = {
        progress_label = {
          fg = "white";
          bold = true;
        };
        progress_normal = {
          fg = "green";
          bg = "darkgray";
        };
        progress_error = {
          fg = "yellow";
          bg = "red";
        };
      };
    };
  };
}
