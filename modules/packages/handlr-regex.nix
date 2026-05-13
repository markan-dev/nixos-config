{
  self,
  inputs,
  ...
}: {
  perSystem = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    packages.handlr-regex = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.handlr-regex;

      extraPackages = [
        pkgs'.select-option
      ];

      addFlag = [
        "open"
        [
          "--selector"
          ''select-option "Open with"''
        ]
        [
          "--enable-selector"
          "true"
        ]
      ];
    };
  };
}
