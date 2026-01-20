{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  config = lib.mkIf cfg.enable {
    programs.nixvim = {
      plugins = {
        # treesitter-textobjects.enable = true;
        auto-session.enable = true;
        cmake-tools.enable = true;
        comment.enable = true;
        guess-indent.enable = true;
        image.enable = true;
        lexima.enable = true;
        mini-icons.enable = true;
        modicator.enable = true;
        notify.enable = true;
        nvim-autopairs.enable = true;
        nvim-surround.enable = true;
        quicker.enable = true;
        todo-comments.enable = true;
        ts-autotag.enable = true;
        web-devicons.enable = true;
      };

      extraPlugins = with pkgs.vimPlugins; [
        sort-nvim
        statuscol-nvim
        text-case-nvim
      ];
    };

    custom.programs.nixvim.luaConfig = [
      ''
        require("sort").setup({})
        require("statuscol").setup({ relculright = true })
        require("textcase").setup({})
      ''
    ];
  };
}
