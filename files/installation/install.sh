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

    sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --option experimental-features "pipe-operators" -m destroy,format,mount -f "$flake_url#$disko_config"

    # sudo nixos-install --option experimental-features "nix-command flakes pipe-operators" --no-channel-copy --no-root-password --flake "$flake"
}


if [ "$1" ] && [ "$2" ] && [ "$3" ]; then
    install "$1" "$2" "$3"
else
    echo "Usage: ./install.sh <host_name> <partition>"
fi
