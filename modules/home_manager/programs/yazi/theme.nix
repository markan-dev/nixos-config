{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  programs.yazi.theme = lib.mkIf cfg.enable {
    mgr = {
      cwd = {fg = "cyan";};
      find_keyword = {
        fg = "yellow";
        bold = true;
        italic = true;
        underline = true;
      };
      find_position = {
        fg = "magenta";
        bg = "reset";
        bold = true;
        italic = true;
      };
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

      border_symbol = "│";
      border_style = {fg = "gray";};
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
      perm_sep = {fg = "gray";};
      perm_type = {fg = "blue";};
      perm_read = {fg = "yellow";};
      perm_write = {fg = "red";};
      perm_exec = {fg = "green";};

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

    pick = {
      border = {fg = "blue";};
      active = {
        fg = "magenta";
        bold = true;
      };
      inactive = {};
    };

    input = {
      border = {fg = "blue";};
      title = {};
      value = {};
      selected = {reversed = true;};
    };

    cmp = {
      border = {fg = "blue";};
    };

    tasks = {
      border = {fg = "blue";};
      title = {};
      hovered = {
        fg = "magenta";
        bold = true;
      };
    };

    which = {
      mask = {bg = "black";};
      cand = {fg = "cyan";};
      rest = {fg = "darkgray";};
      desc = {fg = "magenta";};
      separator = " -> ";
      separator_style = {fg = "gray";};
    };

    help = {
      on = {fg = "cyan";};
      run = {fg = "magenta";};
      hovered = {
        reversed = true;
        bold = true;
      };
      footer = {
        fg = "darkgray";
        bg = "white";
      };
    };

    spot = {
      border = {fg = "blue";};
      title = {fg = "blue";};
      tbl_col = {fg = "cyan";};
      tbl_cell = {
        fg = "magenta";
        bg = "darkgray";
      };
    };

    notify = {
      title_info = {fg = "green";};
      title_warn = {fg = "yellow";};
      title_error = {fg = "red";};
    };

    filetype = {
      rules = [
        {
          mime = "image/*";
          fg = "cyan";
        }
        {
          mime = "{audio;video}/*";
          fg = "yellow";
        }
        {
          mime = "application/{zip;rar;7z*;tar;gzip;xz;zstd;bzip*;lzma;compress;archive;cpio;arj;xar;ms-cab*}";
          fg = "magenta";
        }
        {
          mime = "application/{pdf;doc;rtf}";
          fg = "green";
        }
        {
          mime = "vfs/{absent;stale}";
          fg = "gray";
        }
        {
          url = "*";
          fg = "white";
        }
        {
          url = "*/";
          fg = "blue";
        }
      ];
    };

    icon = {
      dirs = [
        {
          name = ".config";
          text = "";
          fg = "magenta";
        }
        {
          name = ".git";
          text = "";
          fg = "cyan";
        }
        {
          name = ".github";
          text = "";
          fg = "blue";
        }
        {
          name = ".npm";
          text = "";
          fg = "blue";
        }
        {
          name = "Desktop";
          text = "";
          fg = "cyan";
        }
        {
          name = "Development";
          text = "";
          fg = "cyan";
        }
        {
          name = "Documents";
          text = "";
          fg = "cyan";
        }
        {
          name = "Downloads";
          text = "";
          fg = "cyan";
        }
        {
          name = "Library";
          text = "";
          fg = "cyan";
        }
        {
          name = "Movies";
          text = "";
          fg = "cyan";
        }
        {
          name = "Music";
          text = "";
          fg = "cyan";
        }
        {
          name = "Pictures";
          text = "";
          fg = "cyan";
        }
        {
          name = "Public";
          text = "";
          fg = "cyan";
        }
        {
          name = "Videos";
          text = "";
          fg = "cyan";
        }
      ];
    };
  };
}
