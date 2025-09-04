{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.programs.yazi;
  cmd = config.custom.global.cmd;

  mkOpeners = openers:
    mapAttrs (
      _: {
        cmd,
        desc,
      }: [
        {
          inherit desc;
          run = ''${cmd} "$@"'';
          orphan = true;
        }
      ]
    )
    openers;
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.settings.opener = with cmd;
      mkOpeners {
        play = {
          cmd = defaultAppOpener;
          desc = "Play";
        };
        open = {
          cmd = defaultAppOpener;
          desc = "Open";
        };
        edit = {
          cmd = editor;
          desc = "Edit";
        };
        reveal = {
          cmd = reveal;
          desc = "Reveal";
        };
        edit_as_sudo = {
          cmd = sudoEditor;
          desc = "Edit As Sudo";
        };
        graphic_editor = {
          cmd = graphicEditor;
          desc = "Graphic Editor";
        };
        git = {
          cmd = gitCli;
          desc = "Lazygit";
        };
        terminal = {
          cmd = terminal;
          desc = "Terminal";
        };
        zip = {
          cmd = createZip;
          desc = "Create Zip";
        };
        execute = {
          cmd = "";
          desc = "Execute";
        };
      };
  };
}
