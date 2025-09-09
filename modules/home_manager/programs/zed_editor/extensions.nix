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
      "python-refactoring"
      "python-requirements"
      "python-snippets"
      "react-snippets"
      "rust-snippets"
      "toml"
    ];
  };
}
