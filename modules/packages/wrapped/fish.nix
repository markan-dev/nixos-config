{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.fish = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.fish;

      runtimePkgs = with pkgs; [
        fzf
      ];
    };
  };
}
