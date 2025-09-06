#!/usr/bin/env bash


install() {
    local flake
    local host_name
    local partition_name

    host_name="$1"
    partition_name="$2"
    flake="git+https://codeberg.org/supersas/nixos-config#$host_name"

    sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake "$flake" --disk main "$partition_name"
    nix shell nixpkgs#disko --command sudo disko --mode disko --flake "$flake"
    # sudo nixos-install --option experimental-features "nix-command flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake"
}


if [ "$1" ] && [ "$2" ]; then
    install "$1" "$2"
else
    echo "Usage: ./install.sh <host_name> <partition_name>"
fi
