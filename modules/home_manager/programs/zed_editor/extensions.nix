{
  lib,
  config,
  ...
}:
let
  cfg = config.custom.programs.zed-editor;
in
{
  config = lib.mkIf cfg.enable {
    programs.zed-editor.extensions = [
      "html"
      "toml"
      "nix"
      "emmet"
      "git-firefly"
      "lua"
      "pylsp"
    ];
  };
}
