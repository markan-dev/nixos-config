{pkgs, ...}: {
  programs.nixvim = {
    extraPackages = with pkgs; [
      gcc
      git
      nodejs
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
        jsonc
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
