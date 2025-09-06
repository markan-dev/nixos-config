#!/usr/bin/env bash


install() {
    local disko_config
    local flake_url
    local host_name
    local partition

    disko_config="$3"
    flake_url="git+https://codeberg.org/supersas/nixos-config"
    host_name="$1"
    partition="$2"
<<<<<<< HEAD
    flake="git+https://codeberg.org/supersas/nixos-config"

    sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --option experimental-features "pipe-operators" -m destroy,format,mount "$flake/raw/branch/main/hosts/$host_name/disko_config.nix"
=======

    sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --option experimental-features "pipe-operators" -m destroy,format,mount -f "$flake_url#$disko_config"
>>>>>>> 323eed4729a566b89dcbc18baa3c0bd1af7f70e8

    # sudo nixos-install --option experimental-features "nix-command flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake#$host_name"
}


if [ "$1" ] && [ "$2" ]; then
    install "$1" "$2"
else
    echo "Usage: ./install.sh <host_name> <partition>"
fi
