#!/usr/bin/env bash


install() {
    local flake
    local host_name
    local partition

    flake="git+https://codeberg.org/supersas/nixos-config"
    host_name="$1"
    partition="$2"

    sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --option experimental-features "pipe-operators" -m destroy,format,mount "$flake/raw/branch/main/hosts/$host_name/disko-config.nix"
=======

    # sudo nixos-install --option experimental-features "nix-command flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake#$host_name"
}


if [ "$1" ] && [ "$2" ]; then
    install "$1" "$2"
else
    echo "Usage: ./install.sh <host_name> <partition>"
fi
