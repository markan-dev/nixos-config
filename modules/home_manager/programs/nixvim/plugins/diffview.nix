{pkgs, ...}: {
  programs.nixvim = {
    extraPackages = with pkgs; [
      mercurial
    ];

    plugins.diffview = {
      enable = true;
    };
  };
}
