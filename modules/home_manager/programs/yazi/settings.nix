{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.programs.yazi;
  global = config.custom.global;

  mkOpeners = openers:
    mapAttrs (
      _: {
        run,
        desc ? "",
        block ? false,
      }: [
        {
          inherit desc block;
          run = ''${run} "$@"'';
          orphan = true;
        }
      ]
    )
    openers;
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.settings = {
      mgr = {
        linemode = "size";
        scrolloff = 255;
        ratio = [1 2 3];
      };
      open = {
        prepend_rules = [
          {
            url = "bulk-rename.txt";
            use = "bulk-rename";
          }
        ];
      };
      opener = with global.cmd;
        mkOpeners {
          play = {
            run = openWith;
            desc = "Play";
          };
          open = {
            run = openWith;
            desc = "Open";
          };
          edit = {
            run = editor;
            desc = "Edit";
          };
          reveal = {
            run = reveal;
            desc = "Reveal";
          };
          bulk-rename = {
            run = rawEditor;
            block = true;
          };
        };
    };
  };
}
