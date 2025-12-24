{pkgs, ...}: {
  programs.nixvim = {
    plugins = {
      cmake-tools.enable = true;
      comment.enable = true;
      floaterm.enable = true;
      guess-indent.enable = true;
      image.enable = true;
      lazygit.enable = true;
      lexima.enable = true;
      mini-icons.enable = true;
      modicator.enable = true;
      neogit.enable = true;
      notify.enable = true;
      nvim-autopairs.enable = true;
      nvim-surround.enable = true;
      oil.enable = true;
      quicker.enable = true;
      todo-comments.enable = true;
      toggleterm.enable = true;
      treesitter-textobjects.enable = true;
      treesj.enable = true;
      ts-autotag.enable = true;
      web-devicons.enable = true;
    };

    extraPlugins = with pkgs.vimPlugins; [
      sort-nvim
      statuscol-nvim
      text-case-nvim
      vim-rooter
    ];
  };

  custom.programs.nixvim.luaConfig = [
    ''
      require("sort").setup({})
      require("statuscol").setup({ relculright = true })
      require("textcase").setup({})
    ''
  ];
}
