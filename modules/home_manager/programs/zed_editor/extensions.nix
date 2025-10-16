{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.extensions = [
      "dockerfile"
      "ejs"
      "emmet"
      "git-firefly"
      "html"
      "lua"
      "neocmake"
      "nix"
      "pylsp"
      "python-refactoring"
      "python-requirements"
      "toml"
    ];
  };
}
