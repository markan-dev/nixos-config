{
  self,
  inputs,
  ...
}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.fish = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.fish;

      runtimePkgs = with pkgs; [
        fzf
        pkgs'.git
      ];
    };
  };
}
