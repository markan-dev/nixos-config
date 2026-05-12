{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.fish = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.fish;

      extraPackages = with pkgs; [
        croc
        fd
        fzf
        killall
        ripgrep
        tldr
      ];
    };
  };
}
