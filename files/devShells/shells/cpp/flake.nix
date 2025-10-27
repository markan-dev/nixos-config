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
            cmake
            gnumake
            llvmPackages.clang
            llvmPackages.clang-tools
            llvmPackages.libcxx
            neocmakelsp
          ];

          shellHook = ''
            if [ ! -d ".git" ]; then
              git init
            fi
            mkdir -p build
            cd build
            cmake ..
            cmake --build .
          '';
        };
      }
    );
  };
}
