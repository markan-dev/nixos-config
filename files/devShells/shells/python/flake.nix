{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    systems = [
      "x86_64-linux"
    ];
  in {
    devShells = nixpkgs.lib.genAttrs systems (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        default = pkgs.mkShell {
          buildInputs = with pkgs; [
            cargo
            python313
            python313Packages.python-lsp-server
            python313Packages.pygls
            rustc
            ty
            uv
          ];

          shellHook = ''
            if [ ! -d ".git" ]; then
                git init
            fi
            uv sync
            source .venv/bin/activate
          '';
        };
      }
    );
  };
}
