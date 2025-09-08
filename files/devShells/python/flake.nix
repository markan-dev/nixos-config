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

        requirements = [
          "cst_lsp"
        ];
      in {
        default = pkgs.mkShell {
          buildInputs = with pkgs; [
            python314Full
            uv
            cargo
            rustc
          ];

          shellHook = ''
            if [ ! -d "pyproject.toml" ]; then
                uv init
            fi
            uv add ${nixpkgs.lib.concatLines requirements}
            source .venv/bin/activate
          '';
        };
      }
    );
  };
}
