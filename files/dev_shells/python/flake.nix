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
            python314Full
            uv
            cargo
            rustc
          ];

          shellHook = ''
            if [ ! -d "pyproject.toml" ]; then
                uv init
            fi
            uv add -r requirements.txt
            source .venv/bin/activate
          '';
        };
      }
    );
  };
}
