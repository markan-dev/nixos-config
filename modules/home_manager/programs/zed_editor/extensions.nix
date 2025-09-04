{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.extensions = [
      "emmet"
      "git-firefly"
      "html"
      "lua"
      "nix"
      "pylsp"
      "toml"
    ];
  };
}
