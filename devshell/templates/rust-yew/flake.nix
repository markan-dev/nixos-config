{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    rust-overlay,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        overlays = [(import rust-overlay)];
        pkgs = import nixpkgs {
          inherit system overlays;
        };
      in {
        devShells.default = with pkgs;
          mkShell {
            buildInputs = [
              trunk
              (rust-bin.fromRustupToolchainFile ./rust-toolchain.toml)
            ];

            RUSTFMT = lib.getExe pkgs.yew-fmt;

            shellHook = ''
              if [ ! -f "Cargo.toml" ]; then
                cargo init
                cargo add yew -F csr
              fi
            '';
          };
      }
    );
}
