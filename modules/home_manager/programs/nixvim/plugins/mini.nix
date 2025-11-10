{
  programs.nixvim = {
    plugins.mini = {
      enable = true;

      modules = {
        ai = {
          n_lines = 500;
          search_method = "cover_or_next";
        };

        comment = {
          mappings = {
            comment = "<leader>/";
            comment_line = "<leader>/";
            comment_visual = "<leader>/";
            textobject = "<leader>/";
          };
        };

        diff = {
          delay.text_change = 0;
          mappings = {
            apply = "gh";
            goto_first = "[H";
            goto_last = "]H";
            goto_next = "]h";
            goto_prev = "[h";
            reset = "gH";
            textobject = "gh";
          };
          view = {
            style = "sign";
            signs = {
              add = "▌";
              change = "▌";
              delete = "▌";
            };
          };
        };

        surround = {
          mappings = {
            add = "gsa";
            delete = "gsd";
            find = "gsf";
            find_left = "gsF";
            highlight = "gsh";
            replace = "gsr";
            update_n_lines = "gsn";
          };
        };

        statusline.use_icons = true;
      };
    };

    extraConfigLua = ''
      require('mini.statusline').section_location = function()
        return '%2l:%-2v'
      end
    '';
  };
}
