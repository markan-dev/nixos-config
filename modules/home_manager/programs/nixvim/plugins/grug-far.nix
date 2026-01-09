{pkgs, ...}: {
  programs.nixvim = {
    extraPackages = with pkgs; [
      ast-grep
    ];

    plugins.grug-far = {
      enable = true;
    };
  };
}
