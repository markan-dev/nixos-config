{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        texlive = pkgs.texlive.withPackages (ps:
          with ps; [
            xelatex-dev
          ]);
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            texlive
          ];
        };
      }
    );
}
