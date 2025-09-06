#!/usr/bin/env bash


install() {
    local flake
    local host_name
    local partition_name

    flake="git+https://codeberg.org/supersas/nixos-config#$host_name"
    host_name="$1"
    partition_name="$2"

    nix shell nixpkgs#disko
    sudo disko --experimental-features "nix-command flakes" --mode disko --flake "$flake" --disk main "$partition_name"
    sudo nixos-install --experimental-features "nix-command flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake"
}


if [ "$1" ] && [ "$2" ]; then
    install "$1" "$2"
else
    echo "Usage: ./install.sh <host_name> <partition_name>"
fi
