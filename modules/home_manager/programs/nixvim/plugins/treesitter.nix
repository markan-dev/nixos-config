{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim = lib.mkIf cfg.enable {
    extraPackages = with pkgs; [
      gcc
      git
      tree-sitter
    ];

    plugins.treesitter = {
      enable = true;

      grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
        bash
        ssh_config

        nix
        query
        vim
        vimdoc
        lua
        luadoc

        csv
        diff
        editorconfig
        git_config
        git_rebase
        gitattributes
        gitcommit
        gitignore
        ini
        llvm
        markdown
        markdown_inline
        regex
        yaml
        rust
        toml

        css
        html
        http
        javascript
        json
        json5
        php
        php_only
        phpdoc
        sql
        tsx
        typescript
      ];

      settings = {
        highlight.enable = true;
        indent.enable = true;
      };
    };
  };
}
